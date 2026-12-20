import 'dart:convert';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:the_accountant/core/domain/default_categories.dart';
import 'package:the_accountant/core/domain/default_wallet.dart';
import 'package:the_accountant/core/domain/transaction_policy.dart';
import 'package:the_accountant/data/models/category.dart';
import 'package:the_accountant/data/models/transaction.dart';
import 'package:the_accountant/data/models/wallet.dart';
import 'package:the_accountant/data/models/budget.dart';
import 'package:the_accountant/data/models/category_budget_limit.dart';
import 'package:the_accountant/data/models/user.dart';
import 'package:the_accountant/data/models/settings.dart';
import 'package:the_accountant/data/models/user_profile.dart';
import 'package:the_accountant/data/models/payment_method.dart';
import 'package:the_accountant/data/models/recurring_config.dart';
import 'package:the_accountant/data/models/objective.dart';
import 'package:the_accountant/data/models/plan.dart';
import 'package:the_accountant/data/models/investment.dart';
import 'package:the_accountant/data/models/objective_transaction.dart';
import 'package:the_accountant/data/models/associated_title.dart';
import 'package:the_accountant/data/models/sync_state.dart';
import 'package:the_accountant/data/models/exchange_rate.dart';
import 'package:the_accountant/data/models/local_row_version.dart';
import 'package:the_accountant/data/models/local_store_meta.dart';
import 'package:the_accountant/data/models/category_reconciliation.dart';
import 'package:the_accountant/data/models/import_template.dart';
import 'package:the_accountant/data/models/local_id_repair.dart';
import 'package:the_accountant/l10n/app_l10n.dart';

part 'app_database.g.dart';

/// Data class for export queries with resolved category/wallet names
class ExportTransaction {
  final Transaction transaction;
  final String categoryName;
  final String walletName;

  const ExportTransaction({
    required this.transaction,
    required this.categoryName,
    required this.walletName,
  });
}

/// Sync status values
class SyncStatus {
  static const int synced = 0;
  static const int pendingCreate = 1;
  static const int pendingUpdate = 2;
  static const int pendingDelete = 3;
  static const int conflict = 4;

  /// The status a row should carry after being edited locally.
  ///
  /// **An edit must never downgrade a create.** A row the server has never
  /// acknowledged is `pendingCreate`; rewriting it to `pendingUpdate` makes the
  /// next push ask the server to update a row that does not exist, which the
  /// server answers with "not found" — every time, for ever. The record then
  /// sits pending on the device and can never reach the cloud.
  ///
  /// That is not a rare edge case: a brand-new device records transactions
  /// against its own not-yet-uploaded categories and wallets, and the wallet
  /// balance is rewritten on every single transaction. Any mutation helper that
  /// hard-codes `pendingUpdate` will silently strand those records.
  ///
  /// A tombstone stays a tombstone — editing a deleted row is not a
  /// resurrection.
  static int markEdited(int current) {
    if (current == pendingCreate) return pendingCreate;
    if (current == pendingDelete) return pendingDelete;
    return pendingUpdate;
  }

  /// SQL fragment equivalent to [markEdited], for bulk updates that would
  /// otherwise have to read every row first.
  ///
  /// Usable directly in a `customStatement`:
  /// `UPDATE wallets SET balance = ?, sync_status = $markEditedSql WHERE ...`
  static const String markEditedSql =
      'CASE WHEN sync_status = $pendingCreate THEN $pendingCreate '
      'WHEN sync_status = $pendingDelete THEN $pendingDelete '
      'ELSE $pendingUpdate END';
}

/// One title the user has used before, and how it was filed.
class TitleUsage {
  const TitleUsage({
    required this.title,
    required this.useCount,
    required this.categoryId,
  });

  final String title;

  /// How many live transactions carry this title. Drives the ordering: the
  /// thing typed every week should be the first thing offered.
  final int useCount;

  /// The category the most recent transaction with this title was filed under,
  /// or null if none of them had one.
  final String? categoryId;
}

/// Identifiers for the system-managed categories.
///
/// System categories are addressed by **slug**, not by a hard-coded id.
///
/// Schema 12 gave them fixed UUIDs so they would resolve to the same row on
/// every device. That turned out to be actively dangerous: the backend's
/// category primary key is global, so the second user on a server to sync a
/// transfer hit a primary-key collision — and because that collision surfaces at
/// flush time rather than at apply time, it aborted their entire push batch, not
/// just the one record.
///
/// Ids are therefore random per install again, and cross-device identity comes
/// from `categories.default_key` (see [DefaultCategoryCatalog]). Callers resolve
/// the current id with [AppDatabase.requireSystemCategoryId].
class SystemCategories {
  const SystemCategories._();

  static const String transferKey = SystemCategoryKeys.transfer;
  static const String balanceCorrectionKey =
      SystemCategoryKeys.balanceCorrection;

  /// Fixed UUIDs assigned by schema 12, migrated away from in schema 13.
  /// Retained so the migration can find and re-key those rows.
  static const String legacyFixedTransferCategoryId =
      '00000000-0000-4000-8000-000000000001';
  static const String legacyFixedBalanceCorrectionCategoryId =
      '00000000-0000-4000-8000-000000000002';

  /// Pre-schema-12 sentinel ids, which were not GUIDs at all.
  static const String legacyTransferCategoryId = 'transfer-category-0';
  static const String legacyBalanceCorrectionCategoryId =
      'balance-correction-0';

  /// Every slug that identifies a system category.
  static const List<String> allKeys = SystemCategoryKeys.all;
}

@DriftDatabase(
  tables: [
    // Core tables
    Users,
    Categories,
    Wallets,
    Transactions,
    Budgets,
    CategoryBudgetLimits,
    Settings,
    UserProfiles,
    PaymentMethods,
    // New tables
    RecurringConfigs,
    Objectives,
    Plans,
    Investments,
    ObjectiveTransactions,
    AssociatedTitles,
    SyncStates,
    ExchangeRates,
    LocalStoreMetas,
    CategoryReconciliations,
    LocalIdRepairs,
    ImportTemplates,
    LocalRowVersions,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 32;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      // Create what is missing, rather than assuming nothing is there.
      //
      // A store can already hold every table and index while still reporting
      // version 0: building the schema and stamping the version are two steps,
      // and anything that interrupts the gap between them — a second isolate
      // taking the write lock, the process being killed — leaves exactly that.
      //
      // `createAll` on such a store reaches the first index that already exists
      // and throws, so the open fails. Drift then runs `onCreate` again on the
      // next open, and fails again, for ever: the version is never stamped, so
      // nothing ever moves it out of that state. The only escape was clearing
      // app data, which costs the user anything that had not yet synced.
      final existing = await _existingSchemaNames();
      for (final entity in allSchemaEntities) {
        if (existing.contains(entity.entityName)) continue;
        await m.create(entity);
      }
    },
    onUpgrade: (m, from, to) async {
      // These triggers read columns of `categories` and `transactions`, and
      // SQLite refuses to alter a column a trigger names. They are put back by
      // `beforeOpen` once the upgrade is done, so a step that rebuilds either
      // table never has to know they exist.
      await _dropAdjustmentKindTriggers();

      // Columns first, before any step that reads rows.
      //
      // The steps below use typed selects, and those go through the CURRENT
      // generated mapper — which expects every column this build knows about,
      // including ones added by a later step than the one running. Adding a
      // column late therefore breaks an earlier migration on any store old
      // enough to need both: the read fails on a column that is not there yet.
      // Adding a column is independent of everything else, so it is safe to do
      // all of them up front, and it keeps that trap from being re-set.
      if (from < 18) await _addV18Columns(m);
      if (from < 25) await _addV25Columns(m);
      if (from < 26) await _addV26Columns(m);
      if (from < 27) await _addV27Columns(m);
      if (from < 28) await _addV28Schema(m);
      if (from < 29) await _addV29Columns(m);
      if (from < 30) await _addV30Schema(m);

      if (from < 10) {
        // Fix credit/debt isIncome values and recalculate wallet balances
        // Debt (borrowed) transactions should be isIncome=true (money comes IN)
        await customStatement('''
          UPDATE transactions
          SET is_income = 1, updated_at = datetime('now')
          WHERE special_type = 5 AND is_income = 0 AND deleted_at IS NULL
        ''');

        // Credit (lent) transactions should be isIncome=false (money goes OUT)
        await customStatement('''
          UPDATE transactions
          SET is_income = 0, updated_at = datetime('now')
          WHERE special_type = 4 AND is_income = 1 AND deleted_at IS NULL
        ''');

        // Recalculate all wallet balances from scratch
        // Count paid transactions + credit/debt (special_type 4=credit, 5=debt)
        // Skip unpaid upcoming transactions (special_type 1)
        await customStatement('''
          UPDATE wallets SET balance = COALESCE(
            (SELECT SUM(
              CASE WHEN t.is_income = 1 THEN t.amount ELSE -t.amount END
            ) FROM transactions t
            WHERE t.wallet_id = wallets.id
              AND t.deleted_at IS NULL
              AND (t.is_paid = 1 OR t.special_type IN (4, 5))),
            0.0
          ) WHERE deleted_at IS NULL
        ''');
      }

      if (from < 11) {
        // Convert all MONEY from REAL (double dollars) to INTEGER minor units (cents).
        // SQLite column affinity is loose, so we focus on converting the stored VALUES.
        // Order matters: (1) multiply money by 100, (2) add opening_balance column,
        // (3) backfill opening_balance from now-integer cents values.

        // 1) Convert money values to integer cents.
        await customStatement(
          'UPDATE wallets SET balance = CAST(ROUND(balance * 100) AS INTEGER), '
          'credit_limit = CASE WHEN credit_limit IS NULL THEN NULL '
          'ELSE CAST(ROUND(credit_limit * 100) AS INTEGER) END;',
        );
        await customStatement(
          'UPDATE transactions SET amount = CAST(ROUND(amount * 100) AS INTEGER), '
          'paid_amount = CAST(ROUND(paid_amount * 100) AS INTEGER);',
        );
        await customStatement(
          'UPDATE budgets SET amount = CAST(ROUND(amount * 100) AS INTEGER);',
        );
        await customStatement(
          'UPDATE objectives SET target_amount = CAST(ROUND(target_amount * 100) AS INTEGER);',
        );

        // 2) Add the new opening_balance column (defaults to 0).
        await m.addColumn(wallets, wallets.openingBalance);

        // 3) Backfill opening_balance so that
        //    opening_balance + Σ(realized txn effects) == current balance.
        //    Money is already integer cents at this point.
        await customStatement(
          'UPDATE wallets SET opening_balance = balance - COALESCE('
          '(SELECT SUM(CASE WHEN t.is_income = 1 THEN t.amount ELSE -t.amount END) '
          'FROM transactions t WHERE t.wallet_id = wallets.id '
          'AND t.deleted_at IS NULL '
          'AND (t.is_paid = 1 OR t.special_type IN (4, 5))), 0);',
        );
      }

      if (from < 12) {
        await _migrateToV12(m);
      }

      if (from < 13) {
        await _migrateToV13(m);
      }

      if (from < 14) {
        await _migrateToV14(m);
      }

      if (from < 15) {
        await _migrateToV15(m);
      }

      if (from < 16) {
        await _migrateToV16(m);
      }
      if (from < 17) {
        await _migrateToV17();
      }
      if (from < 18) {
        await _migrateToV18(m);
      }
      if (from < 19) {
        await _migrateToV19(m);
      }
      if (from < 20) {
        await _migrateToV20(m);
      }
      if (from < 21) {
        await _migrateToV21(m);
      }

      if (from < 22) {
        await _migrateToV22(m);
      }

      if (from < 23) {
        await _migrateToV23(m);
      }

      if (from < 24) {
        await _migrateToV24(m);
      }

      if (from < 25) {
        await _migrateToV25(m);
      }

      if (from < 26) {
        await linkLegacySettlements();
      }

      if (from < 31) {
        await clearLoanDueDatesOnTheirDay();
      }

      if (from < 32 && await _tableExists('transactions')) {
        await _ensureColumn(m, transactions, transactions.counterCurrency);
      }
    },
    beforeOpen: (details) async {
      // NOTE on foreign keys: SQLite leaves FK enforcement off by default and we
      // deliberately keep it that way. Existing installs can contain rows that
      // reference hard-deleted parents, and switching enforcement on globally
      // would turn those legacy rows into hard write failures during ordinary
      // use. Instead, the sync layer validates every referenced parent
      // explicitly before applying a pulled child (see
      // `SyncService._missingParentFor`), which gives the same protection with
      // an actionable diagnostic and a retry path rather than a raw constraint
      // error.
      //
      // The single LocalStoreMeta row must exist before anything reads it.
      await _ensureLocalStoreMetaRow();
      await _installSyncStatusGuards();
      await _installRowVersionTriggers();
      await _installPartialIndexes();
      await _installAdjustmentKindTriggers();
    },
  );

  /// The triggers that derive a balance correction's kind, by name and event.
  @visibleForTesting
  static const adjustmentKindTriggers = [
    ('trg_transactions_adjustment_kind_insert', 'AFTER INSERT'),
    (
      'trg_transactions_adjustment_kind_update',
      'AFTER UPDATE OF category_id, transaction_type',
    ),
  ];

  Future<void> _dropAdjustmentKindTriggers() async {
    for (final (name, _) in adjustmentKindTriggers) {
      await customStatement('DROP TRIGGER IF EXISTS $name');
    }
  }

  /// SQL deciding the kind a `regular`/`adjustment` row should carry, from
  /// the category of the row named `NEW` (in a trigger) or `transactions`.
  static String _adjustmentKindSql(String row) =>
      '''
      CASE WHEN EXISTS (
        SELECT 1 FROM categories c
         WHERE c.id = $row.category_id
           AND c.default_key = '${SystemCategoryKeys.balanceCorrection}'
      ) THEN '${TransactionType.adjustment.storageValue}'
        ELSE '${TransactionType.regular.storageValue}' END''';

  /// Keep `transaction_type` reading `adjustment` exactly when a row is filed
  /// under the balance-correction category.
  ///
  /// A correction is not money earned or spent, and analytics can only leave
  /// it out if the row says what it is: [TransactionPolicy] works on the row
  /// alone and cannot know the category's id, which is random per install.
  /// The category stays the single source of truth; the kind is derived from
  /// it, the same way a transfer is marked as well as filed under Transfer.
  ///
  /// Triggers rather than call sites, because a row reaches that category by
  /// more routes than any of them can be trusted to cover: the correction
  /// sheet, an edit that re-files a row, a pull from another device or from an
  /// older build that never set the kind, a restore, and the system-category
  /// merge that re-keys rows. Only `regular` and `adjustment` rows are touched —
  /// a transfer leg or a generated occurrence keeps its kind wherever it is
  /// filed. The derived kind does not change `sync_status`: it is a reading of
  /// data the server already holds, not an edit.
  ///
  /// The closing UPDATE brings rows written before the triggers existed, or
  /// whose category gained its slug later, into line.
  ///
  /// Both halves look before they write. A settled store must open without a
  /// write lock — other isolates write to the same file — and an UPDATE takes
  /// one even when it matches nothing.
  Future<void> _installAdjustmentKindTriggers() async {
    final regular = TransactionType.regular.storageValue;
    final adjustment = TransactionType.adjustment.storageValue;
    final existing = await _existingObjectNames('trigger');

    for (final (name, event) in adjustmentKindTriggers) {
      if (existing.contains(name)) continue;
      await customStatement('''
        CREATE TRIGGER IF NOT EXISTS $name
        $event ON transactions
        WHEN NEW.transaction_type IN ('$regular', '$adjustment')
         AND NEW.transaction_type IS NOT ${_adjustmentKindSql('NEW')}
        BEGIN
          UPDATE transactions
             SET transaction_type = ${_adjustmentKindSql('NEW')}
           WHERE id = NEW.id;
        END;
      ''');
    }

    await reclassifyAdjustmentKinds();
  }

  /// Bring every `regular`/`adjustment` row's kind back in line with its
  /// category.
  ///
  /// The triggers keep this true as rows change, but a category that arrives
  /// after the rows filed under it is invisible to them. A pull that folds this
  /// device's copy of a built-in category into the account's copy re-points the
  /// rows first and inserts the survivor after, so for that moment every
  /// correction looked uncategorised and was re-marked as ordinary spending
  /// and income, until the next launch ran this. Looks before it writes, like
  /// the trigger install.
  Future<void> reclassifyAdjustmentKinds() async {
    final regular = TransactionType.regular.storageValue;
    final adjustment = TransactionType.adjustment.storageValue;
    final misfiled =
        '''
      transaction_type IN ('$regular', '$adjustment')
      AND transaction_type IS NOT ${_adjustmentKindSql('transactions')}''';
    final anyMisfiled = await customSelect(
      'SELECT 1 FROM transactions WHERE $misfiled LIMIT 1',
    ).get();
    if (anyMisfiled.isEmpty) return;

    await customStatement('''
      UPDATE transactions
         SET transaction_type = ${_adjustmentKindSql('transactions')}
       WHERE $misfiled
    ''');
  }

  /// Schema 25 gives every existing budget the currency it was already being
  /// read in, so nothing changes meaning at the upgrade.
  ///
  /// The column itself is added earlier, with the other columns. This step is
  /// only the backfill, and it is deliberately the *current* display currency:
  /// that is what the app has been interpreting these amounts as, so writing it
  /// down changes nothing today and stops it drifting tomorrow. Leaving them
  /// null would have been simpler and would have kept the defect — the whole
  /// point is that an existing $100 budget must not silently become €100 the
  /// first time the default account changes.
  ///
  /// Raw SQL rather than the wallet DAO, because a migration must not read rows
  /// through the generated mapper. The ordering mirrors `resolveDefaultWallet`:
  /// the live flagged account, else the first live one. With no accounts at all
  /// the subquery yields null, the budgets stay unstated, and they fall back at
  /// read time exactly as before.
  Future<void> _migrateToV25(Migrator m) async {
    if (!await _tableExists('budgets')) return;
    if (!await _tableExists('wallets')) return;

    await customStatement('''
      UPDATE budgets SET currency = (
        SELECT currency FROM wallets
         WHERE is_archived = 0 AND deleted_at IS NULL
         ORDER BY is_default DESC, order_index ASC, created_at ASC
         LIMIT 1
      )
      WHERE currency IS NULL
    ''');
  }

  /// Schema 24 adds the local row-version counter.
  ///
  /// Additive and local-only: a new table, no existing row touched, nothing new
  /// sent anywhere. Existing rows have no version until they are next written,
  /// and an absent version reads as "unknown", which every caller already has to
  /// handle — a row whose version cannot be established is treated as one this
  /// device may still have something to say about, which is the safe direction.
  Future<void> _migrateToV24(Migrator m) async {
    await _ensureTable(m, localRowVersions);
  }

  /// Keep [localRowVersions] up to date without trusting the call sites.
  ///
  /// A trigger per synced table, because the alternative is remembering to bump
  /// a counter in every write path in the app — and the one that gets forgotten
  /// is exactly the one that then loses an edit. Installed on open rather than
  /// in a migration so a store that has been through any upgrade path ends up
  /// with the same set.
  Future<void> _installRowVersionTriggers() async {
    final existing = await _existingObjectNames('trigger');

    for (final table in syncedTableNames) {
      if (existing.contains('trg_${table}_row_version_insert') &&
          existing.contains('trg_${table}_row_version_update')) {
        continue;
      }

      await customStatement('''
        CREATE TRIGGER IF NOT EXISTS trg_${table}_row_version_insert
        AFTER INSERT ON $table
        BEGIN
          INSERT INTO local_row_versions (sync_table, entity_id, revision)
          VALUES ('$table', NEW.id, 1)
          ON CONFLICT(sync_table, entity_id)
          DO UPDATE SET revision = revision + 1;
        END;
      ''');

      await customStatement('''
        CREATE TRIGGER IF NOT EXISTS trg_${table}_row_version_update
        AFTER UPDATE ON $table
        BEGIN
          INSERT INTO local_row_versions (sync_table, entity_id, revision)
          VALUES ('$table', NEW.id, 1)
          ON CONFLICT(sync_table, entity_id)
          DO UPDATE SET revision = revision + 1;
        END;
      ''');
    }
  }

  /// A row's sync status, or null when the row is not here.
  ///
  /// One statement over a table name from the known set, rather than nine
  /// typed selects that would all say the same thing.
  Future<int?> rowSyncStatus(String table, String id) async {
    if (!syncedTableNames.contains(table)) return null;

    final row = await customSelect(
      'SELECT sync_status FROM $table WHERE id = ?',
      variables: [Variable<String>(id)],
    ).getSingleOrNull();

    return row?.read<int>('sync_status');
  }

  /// Give every row that has something to push a version, if it has not got one.
  ///
  /// Rows that existed before schema 24 have no version until they are next
  /// written, and a row that was already pending at the moment of the upgrade
  /// reaches its first upload in exactly that state. Without a version there is
  /// nothing for the acknowledgement to compare against, and the only options
  /// left are to clear the flag blindly — which loses any edit made during that
  /// upload — or never to clear it at all.
  ///
  /// Establishing the version *before* the payload is read is what makes it
  /// usable: from that point on the pair moves together.
  Future<void> ensureRowVersionsForPending() async {
    for (final table in syncedTableNames) {
      await customStatement(
        'INSERT OR IGNORE INTO local_row_versions (sync_table, entity_id, revision) '
        "SELECT '$table', id, 1 FROM $table WHERE sync_status > 0",
      );
    }
  }

  /// The current local version of one row, or null if it has never been written
  /// since versions were introduced.
  Future<int?> rowRevision(String table, String id) async {
    final row =
        await (select(localRowVersions)
              ..where((v) => v.syncTable.equals(table) & v.entityId.equals(id)))
            .getSingleOrNull();
    return row?.revision;
  }

  /// Every version in one read, for callers settling a whole batch.
  Future<Map<String, int>> rowRevisionsFor(Iterable<String> tables) async {
    final wanted = tables.toSet();
    if (wanted.isEmpty) return const {};

    final rows = await (select(
      localRowVersions,
    )..where((v) => v.syncTable.isIn(wanted))).get();

    return {for (final r in rows) '${r.syncTable}:${r.entityId}': r.revision};
  }

  /// Clear a row's pending flag, but only if it is still the version [revision]
  /// names.
  ///
  /// One statement, so there is no gap between deciding and writing. Reading the
  /// row, comparing it in Dart and then writing unconditionally leaves an
  /// interval in which an edit lands and is then marked as already sent — which
  /// is the shape of the bug this replaces, only narrower.
  ///
  /// Does nothing when the row has moved on, which is the point.
  Future<void> markSyncedIfUnchanged({
    required String table,
    required String id,
    required int revision,
  }) async {
    if (!syncedTableNames.contains(table)) return;

    await customStatement(
      'UPDATE $table SET sync_status = ${SyncStatus.synced} WHERE id = ? '
      'AND EXISTS (SELECT 1 FROM local_row_versions v '
      'WHERE v.sync_table = ? AND v.entity_id = ? AND v.revision = ?)',
      [id, table, id, revision],
    );
  }

  /// Every row with something to push, as `table:id:version`.
  ///
  /// The version is part of it so a row edited again reads as a different
  /// entry: the question callers ask is whether there is work a sync has not
  /// yet seen, not merely whether anything is pending.
  Future<Set<String>> pendingRowFingerprints() async {
    final out = <String>{};
    for (final table in syncedTableNames) {
      final rows = await customSelect(
        'SELECT t.id AS id, v.revision AS revision FROM $table t '
        'LEFT JOIN local_row_versions v '
        'ON v.sync_table = ? AND v.entity_id = t.id '
        'WHERE t.sync_status > 0',
        variables: [Variable<String>(table)],
      ).get();
      for (final row in rows) {
        out.add(
          '$table:${row.read<String>('id')}:'
          '${row.readNullable<int>('revision')}',
        );
      }
    }
    return out;
  }

  /// Set `updated_at` to now on rows a pull found unchanged, leaving everything
  /// else about them alone.
  ///
  /// Guarded on the row still being synced, so a row the user edited after the
  /// pull compared it keeps the time of that edit.
  Future<void> stampConfirmedRows(String table, Iterable<String> ids) async {
    if (!syncedTableNames.contains(table)) return;
    final all = ids.toList();
    if (all.isEmpty) return;

    // The same representation every other raw write to these columns uses.
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    // Well under SQLite's bound-variable limit, whatever it is set to.
    const chunkSize = 500;
    for (var start = 0; start < all.length; start += chunkSize) {
      final chunk = all.sublist(
        start,
        (start + chunkSize).clamp(0, all.length),
      );
      final marks = List.filled(chunk.length, '?').join(', ');
      await customStatement(
        'UPDATE $table SET updated_at = ? '
        'WHERE sync_status = ${SyncStatus.synced} AND id IN ($marks)',
        [now, ...chunk],
      );
    }
  }

  @visibleForTesting
  Future<void> installRowVersionTriggersForTest() =>
      _installRowVersionTriggers();

  /// Schema 12 does four things, all of them designed to leave existing rows
  /// recoverable:
  ///
  /// 1. **System categories get real UUIDs.** `transfer-category-0` /
  ///    `balance-correction-0` are not GUIDs, so the backend could never accept
  ///    a transfer. Both the category rows and every transaction referencing
  ///    them are rewritten to the new deterministic ids, in that order, so no
  ///    reference is ever dangling. If a row with the new id somehow already
  ///    exists the legacy row is folded into it rather than colliding.
  /// 2. **Every never-uploaded category becomes pending-create.** Default
  ///    categories were written with `syncStatus = synced` even though they had
  ///    never been pushed, so the server rejected every transaction that
  ///    referenced them. Re-pushing an already-present category is a no-op
  ///    server-side (create is idempotent on id), so flipping all synced rows is
  ///    safe and self-healing for users whose categories *did* upload.
  /// 3. **Objective links move to `transactions.objective_id`.** The junction
  ///    table never synced; its contents are backfilled onto the transaction so
  ///    the single synced column becomes the source of truth.
  /// 4. **Recurrence occurrence keys are backfilled** for already-generated
  ///    instances so the new uniqueness constraint can't reject legitimate
  ///    history, and duplicates that already exist are collapsed first.
  Future<void> _migrateToV12(Migrator m) async {
    await _ensureTable(m, localStoreMetas);
    await _ensureColumn(m, transactions, transactions.occurrenceKey);
    await applyV12DataMigrations();
  }

  /// The data half of the schema-12 migration, separated from the schema half so
  /// it can be exercised directly by tests against a database that already has
  /// the v12 columns. (Public for that reason only; nothing else should call it.)
  Future<void> applyV12DataMigrations() async {
    // --- 1. System category identity ------------------------------------
    for (final (legacyId, newId) in const [
      (
        SystemCategories.legacyTransferCategoryId,
        SystemCategories.legacyFixedTransferCategoryId,
      ),
      (
        SystemCategories.legacyBalanceCorrectionCategoryId,
        SystemCategories.legacyFixedBalanceCorrectionCategoryId,
      ),
    ]) {
      // Re-point children first only if the new parent already exists;
      // otherwise rename the parent row in place and children follow.
      await customStatement(
        'UPDATE OR IGNORE categories SET id = ?, sync_status = ? '
        'WHERE id = ? AND NOT EXISTS (SELECT 1 FROM categories WHERE id = ?)',
        [newId, SyncStatus.pendingCreate, legacyId, newId],
      );
      await customStatement(
        'UPDATE transactions SET category_id = ? WHERE category_id = ?',
        [newId, legacyId],
      );
      await customStatement(
        'UPDATE categories SET main_category_id = ? WHERE main_category_id = ?',
        [newId, legacyId],
      );
      // Anything still on the legacy id means the new row already existed;
      // drop the now-unreferenced legacy row.
      await customStatement('DELETE FROM categories WHERE id = ?', [legacyId]);
    }

    // --- 2. Make local categories uploadable -----------------------------
    await customStatement(
      'UPDATE categories SET sync_status = ? WHERE sync_status = ? '
      'AND deleted_at IS NULL',
      [SyncStatus.pendingCreate, SyncStatus.synced],
    );

    // --- 3. Objective junction -> transactions.objective_id --------------
    await customStatement('''
      UPDATE transactions
      SET objective_id = (
            SELECT ot.objective_id FROM objective_transactions ot
            WHERE ot.transaction_id = transactions.id LIMIT 1
          ),
          sync_status = CASE WHEN sync_status = ${SyncStatus.synced}
                             THEN ${SyncStatus.pendingUpdate} ELSE sync_status END
      WHERE objective_id IS NULL
        AND EXISTS (SELECT 1 FROM objective_transactions ot
                    WHERE ot.transaction_id = transactions.id)
    ''');

    // --- 4. Recurrence occurrence keys -----------------------------------
    // Drift stores DateTime columns as Unix seconds, so the 'unixepoch'
    // modifier is required to read a calendar day out of them. The resulting
    // day is UTC, which is exactly what RecurringService.occurrenceKeyFor
    // produces at runtime — the two must agree or the backfilled keys would
    // never match newly generated ones.
    //
    // Collapse pre-existing duplicates (same config + same UTC day) down to the
    // oldest row so the unique index below can be created at all.
    await customStatement('''
      DELETE FROM transactions
      WHERE recurring_config_id IS NOT NULL
        AND rowid NOT IN (
          SELECT MIN(rowid) FROM transactions
          WHERE recurring_config_id IS NOT NULL
          GROUP BY recurring_config_id, date(date, 'unixepoch')
        )
    ''');
    await customStatement('''
      UPDATE transactions
      SET occurrence_key =
            recurring_config_id || '@' || date(date, 'unixepoch')
      WHERE recurring_config_id IS NOT NULL AND occurrence_key IS NULL
    ''');
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS idx_transactions_occurrence_key '
      'ON transactions (occurrence_key)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_transactions_paired '
      'ON transactions (paired_transaction_id)',
    );
  }

  /// Schema 13 gives every built-in category a cross-device identity and
  /// retires the two fixed system-category UUIDs.
  ///
  /// 1. **Add `categories.default_key`.**
  /// 2. **Re-key the fixed system UUIDs.** Schema 12 gave Transfer and Balance
  ///    Correction hard-coded ids so they would resolve identically everywhere.
  ///    That is unsafe: the backend's category primary key is global, so the
  ///    second user to sync a transfer collides — and the collision surfaces at
  ///    flush time, aborting their whole push batch rather than one record. Those
  ///    rows get fresh random ids (references re-pointed) plus their slug.
  /// 3. **Backfill slugs for existing defaults**, matched on name + direction.
  ///    Only rows flagged `is_default` are considered, so a user-created category
  ///    that happens to be called "Groceries" is never claimed as a built-in.
  /// 4. **Merge duplicates** that already accumulated — one row per slug,
  ///    survivor chosen deterministically, references re-pointed, nothing
  ///    deleted outright.
  /// 5. **Normalise `transaction_type`.** Rows pulled by an older build were
  ///    written as `recurringInstance`, which matched neither the column
  ///    convention nor the domain policy, so a synced recurrence instance
  ///    stopped being recognised as one.
  Future<void> _migrateToV13(Migrator m) async {
    await _ensureColumn(m, categories, categories.defaultKey);
    await applyV13DataMigrations();
    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS idx_categories_default_key '
      'ON categories (default_key)',
    );
  }

  // ==================== MIGRATION INTROSPECTION ====================
  //
  // Every schema step below asks the database what it actually contains before
  // changing it, instead of trusting `user_version` to describe it.
  //
  // Those two can disagree. An upgrade that adds a column and then fails —
  // process killed, device out of storage, app force-closed mid-update — leaves
  // the column in place with the version un-recorded, because SQLite commits
  // each `ALTER TABLE` on its own and Drift stamps the version at the end. The
  // next launch replays the migration from the old version, hits
  // `duplicate column name: occurrence_key`, and the database will not open at
  // all. The user is then locked out of their own records, and the only advice
  // that "works" — clear app data — destroys everything not yet uploaded.
  //
  // So a schema step that is already done is skipped, and the data step that
  // follows it still runs. Skipping the whole migration because its column
  // exists would be the same bug wearing a different hat: the column would be
  // there and the backfill that gives it meaning would not.

  /// Names of everything already in this database's schema.
  ///
  /// Read once and compared in memory: `onCreate` runs before the database is
  /// usable for ordinary queries, and asking about each entity in turn would be
  /// a round trip apiece at the least convenient moment.
  Future<Set<String>> _existingSchemaNames() async {
    final rows = await customSelect(
      "SELECT name FROM sqlite_master "
      "WHERE type IN ('table', 'index', 'view', 'trigger')",
    ).get();
    return rows.map((row) => row.read<String>('name')).toSet();
  }

  Future<bool> _tableExists(String name) async {
    final rows = await customSelect(
      "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?",
      variables: [Variable<String>(name)],
    ).get();
    return rows.isNotEmpty;
  }

  Future<bool> _columnExists(String table, String column) async {
    if (!await _tableExists(table)) return false;
    // PRAGMA does not take bound parameters, but `table` here is always a
    // Drift-generated name, never user input.
    final rows = await customSelect('PRAGMA table_info($table)').get();
    return rows.any((row) => row.read<String>('name') == column);
  }

  /// Create [table] unless the database already has it.
  Future<void> _ensureTable(Migrator m, TableInfo table) async {
    if (await _tableExists(table.actualTableName)) return;
    await m.createTable(table);
  }

  /// Add [column] to [table] unless the database already has it.
  Future<void> _ensureColumn(
    Migrator m,
    TableInfo table,
    GeneratedColumn column,
  ) async {
    if (await _columnExists(table.actualTableName, column.name)) return;
    await m.addColumn(table, column);
  }

  /// Schema 14: somewhere to keep a reconciliation question the server asked
  /// about a built-in category, until the user answers it — plus a one-off
  /// clean-up of budget category references.
  ///
  /// The new table is device-local and exists because the question outlives the
  /// sync that raised it: the user may be offline, or simply not looking, and
  /// the alternative to remembering it is re-pushing a create the server will
  /// reject every single time.
  ///
  /// The clean-up drops budget references to wallets and categories that are
  /// already gone. `walletIds`, `categoryIds`, and the legacy `categoryId` are
  /// not foreign keys and earlier builds did not prune them on delete, so a
  /// budget can be scoped to rows that no longer exist — which makes it count
  /// nothing, and would make it unpushable now that the server checks that a
  /// budget's wallets and categories are live. Non-destructive: it removes
  /// pointers to deleted rows, never a budget.
  Future<void> _migrateToV14(Migrator m) async {
    await _ensureTable(m, categoryReconciliations);
    await applyV14DataMigrations();
  }

  /// The data half of the schema-14 migration. (Public so it can be exercised
  /// directly.)
  Future<void> applyV14DataMigrations() async {
    await pruneDeadBudgetReferences();
  }

  /// Schema 15: give onboarding's timestamp wallet ids a real UUID.
  ///
  /// Post-signup onboarding minted its wallet id from
  /// `DateTime.now().millisecondsSinceEpoch`. The backend's `SyncChange.EntityId`
  /// is a `Guid`, so such an id cannot bind at all — and because the push is one
  /// request, the single bad wallet rejects the whole batch. The user's first
  /// wallet, and every transaction, objective and budget filed against it, stay
  /// pending forever with nothing on screen to say why.
  ///
  /// Only a wallet the server has never seen is re-keyed; see
  /// [rekeyUnsyncedNonUuidWallets] for why the rest are left alone.
  Future<void> _migrateToV15(Migrator m) async {
    await _ensureTable(m, localIdRepairs);
    await applyV15DataMigrations();
  }

  /// The data half of the schema-15 migration. (Public so it can be exercised
  /// directly.)
  Future<void> applyV15DataMigrations() async {
    await rekeyUnsyncedNonUuidWallets();
  }

  /// Schema 16: record which transfer a fee belongs to.
  ///
  /// Purely additive — one nullable column, no backfill. Existing transfers have
  /// no fee, which is exactly what null means here.
  Future<void> _migrateToV16(Migrator m) async {
    await _ensureColumn(m, transactions, transactions.feeForTransactionId);
  }

  /// Schema 17: give the two built-ins that were both called "Loan" distinct
  /// names.
  ///
  /// Categories are one flat list now — the user picks from all of them
  /// whichever way the money is going — so two rows called "Loan" are two rows
  /// nobody can tell apart. They used to be distinguishable only by which side
  /// of the ledger they sat on, which is exactly the distinction that stopped
  /// being shown.
  ///
  /// Only rows still carrying the old default name are touched: someone who
  /// renamed the category themselves keeps their own name. Tombstones are left
  /// alone, so this cannot push an update for a row that is on its way out.
  Future<void> _migrateToV17() async {
    if (!await _tableExists('categories')) return;

    for (final spec in DefaultCategoryCatalog.all) {
      final previousName = spec.legacyName;
      if (previousName == null) continue;

      final stale =
          await (select(categories)..where(
                (c) =>
                    c.defaultKey.equals(spec.key) &
                    c.name.equals(previousName) &
                    c.deletedAt.isNull(),
              ))
              .get();

      for (final row in stale) {
        await (update(categories)..where((c) => c.id.equals(row.id))).write(
          CategoriesCompanion(
            name: Value(spec.name),
            updatedAt: Value(DateTime.now()),
            // Never downgrades a create; never resurrects a tombstone.
            syncStatus: Value(SyncStatus.markEdited(row.syncStatus)),
          ),
        );
      }
    }
  }

  /// Schema 18: make budgets work, and retire the two columns that stopped them
  /// working.
  ///
  /// A budget carried its limit twice. `amount` is the real column, in cents,
  /// and it is what every calculation reads; `limit` is an older one holding
  /// major-unit dollars. The create form only ever wrote `limit`, and `amount`
  /// is required on insert, so creating a budget threw outright and nothing
  /// reached the database at all. Rows that predate that, or arrived from
  /// another device, can hold either.
  ///
  /// It carried its category twice as well. `categoryIds` is the real scope and
  /// the only one that syncs; `categoryId` is an older single reference that
  /// the calculations read instead — and the form filled it with the category's
  /// *name* rather than its id, so every lookup missed and the budget silently
  /// counted every category.
  ///
  /// So this migration folds both legacy columns into the real ones before
  /// dropping them: a missing `amount` is taken from `limit`, and a
  /// `categoryId` is resolved to a genuine id, by name when that is what it
  /// holds, before joining `categoryIds`. A name that matches nothing is left
  /// behind rather than guessed at, which turns the budget into an unscoped one
  /// — the same thing it was already doing, only now visibly.
  /// Schema 21: set an account aside, and let a transfer cross currencies.
  ///
  /// Purely additive. Every existing account is live and counted, and every
  /// existing transfer was within one currency, which is what null on the two
  /// transaction columns already means.
  /// Three regional preferences that had no home.
  ///
  /// Additive, and each column's default is exactly what the app did when there
  /// was no setting, so an existing install sees no change until it asks for
  /// one.
  Future<void> _migrateToV23(Migrator m) async {
    await _ensureColumn(m, settings, settings.symbolPosition);
    await _ensureColumn(m, settings, settings.timeFormat);
    await _ensureColumn(m, settings, settings.firstDayOfWeek);
  }

  /// Saved column mappings for imported statements.
  ///
  /// A new table and nothing else — there is no data to fold in, because
  /// nothing could describe a bank's export before there was somewhere to keep
  /// the description.
  Future<void> _migrateToV22(Migrator m) async {
    final existing = await _existingSchemaNames();
    if (!existing.contains(importTemplates.actualTableName)) {
      await m.createTable(importTemplates);
    }
  }

  Future<void> _migrateToV21(Migrator m) async {
    await _ensureColumn(m, wallets, wallets.isArchived);
    await _ensureColumn(m, wallets, wallets.excludeFromTotal);
    await _ensureColumn(m, transactions, transactions.fxRate);
    await _ensureColumn(m, transactions, transactions.counterAmount);
  }

  /// Schema 20: title rules sync, so a deleted one needs a tombstone.
  ///
  /// Purely additive. Every existing rule is live, which is what a null here
  /// already means.
  Future<void> _migrateToV20(Migrator m) async {
    await _ensureColumn(m, associatedTitles, associatedTitles.deletedAt);
  }

  /// Schema 19: somewhere to keep a per-category cap inside a budget.
  ///
  /// Purely additive. The unique index is partial rather than a table
  /// constraint so a deleted limit does not block setting a new one for the
  /// same budget and category, which matches the server's filtered index.
  Future<void> _migrateToV19(Migrator m) async {
    await _ensureTable(m, categoryBudgetLimits);
    await _installPartialIndexes();
  }

  /// The schema half of the schema-18 migration, run before any data step.
  /// The budget currency column, added with the other columns rather than in
  /// its own step: everything below reads rows through the current generated
  /// mapper, which expects every column this build knows about.
  /// Insurance and bonds: a plan's provider, reference and tax at source; and
  /// the units an investment transaction moves.
  Future<void> _addV29Columns(Migrator m) async {
    if (await _tableExists('plans')) {
      await _ensureColumn(m, plans, plans.provider);
      await _ensureColumn(m, plans, plans.reference);
      await _ensureColumn(m, plans, plans.taxRate);
    }
    if (await _tableExists('transactions')) {
      await _ensureColumn(m, transactions, transactions.units);
    }
  }

  /// Funds, shares and other holdings.
  Future<void> _addV30Schema(Migrator m) async {
    if (!await _tableExists('investments')) await m.createTable(investments);
  }

  /// EMIs, loans, DPS and FDR: their table, and the link on a transaction.
  Future<void> _addV28Schema(Migrator m) async {
    if (!await _tableExists('plans')) await m.createTable(plans);
    if (!await _tableExists('transactions')) return;
    await _ensureColumn(m, transactions, transactions.planId);
    await _ensureColumn(m, transactions, transactions.planInstallment);
  }

  Future<void> _addV27Columns(Migrator m) async {
    if (!await _tableExists('wallets')) return;
    await _ensureColumn(m, wallets, wallets.paymentDueDay);
    await _ensureColumn(m, wallets, wallets.dueReminderDays);
  }

  Future<void> _addV26Columns(Migrator m) async {
    if (!await _tableExists('transactions')) return;
    await _ensureColumn(m, transactions, transactions.settlesTransactionId);
    if (!await _tableExists('recurring_configs')) return;
    await _ensureColumn(m, recurringConfigs, recurringConfigs.amount);
    await _ensureColumn(m, recurringConfigs, recurringConfigs.walletId);
    await _ensureColumn(m, recurringConfigs, recurringConfigs.autoPay);
    if (!await _tableExists('categories')) return;
    await _ensureColumn(m, categories, categories.isArchived);
  }

  Future<void> _addV25Columns(Migrator m) async {
    if (!await _tableExists('budgets')) return;
    await _ensureColumn(m, budgets, budgets.currency);
  }

  Future<void> _addV18Columns(Migrator m) async {
    if (!await _tableExists('budgets')) return;
    await _ensureColumn(m, budgets, budgets.periodLength);
    await _ensureColumn(m, budgets, budgets.rollover);
  }

  Future<void> _migrateToV18(Migrator m) async {
    if (!await _tableExists('budgets')) return;

    final hasLegacyLimit = await _columnExists('budgets', 'limit');
    final hasLegacyCategory = await _columnExists('budgets', 'category_id');

    if (hasLegacyLimit) {
      // Dollars to cents, only where the real column has nothing to say.
      await customStatement('''
        UPDATE budgets
        SET amount = CAST(ROUND("limit" * 100) AS INTEGER)
        WHERE (amount IS NULL OR amount = 0)
          AND "limit" IS NOT NULL
          AND "limit" > 0
      ''');
    }

    if (hasLegacyCategory) {
      await _foldLegacyBudgetCategories();
    }

    // Both are gone from the table definition now, so the columns have to go
    // too or every generated insert names a column SQLite does not have.
    if (hasLegacyLimit) {
      await customStatement('ALTER TABLE budgets DROP COLUMN "limit"');
    }
    if (hasLegacyCategory) {
      await customStatement('ALTER TABLE budgets DROP COLUMN category_id');
    }
  }

  /// Move each budget's single legacy category into its `categoryIds` array.
  ///
  /// The value is an id on rows that came from sync and a display name on rows
  /// the create form wrote, so both are tried.
  ///
  /// A value that matches neither is written to [localIdRepairs] rather than
  /// discarded quietly. It was never matching a transaction, so the budget was
  /// already reading zero — but an unresolvable reference leaves the budget with
  /// no scope at all, and an unscoped budget counts *everything*. That is a
  /// visible jump from zero to the whole month's spending, and the user
  /// deserves a record of why rather than a number that changed on its own.
  Future<void> _foldLegacyBudgetCategories() async {
    final rows = await customSelect(
      'SELECT id, category_id, category_ids, sync_status FROM budgets '
      "WHERE category_id IS NOT NULL AND category_id != ''",
    ).get();
    if (rows.isEmpty) return;

    final live = await (select(
      categories,
    )..where((c) => c.deletedAt.isNull())).get();
    final byId = {for (final c in live) c.id: c};
    final byName = <String, Category>{};
    for (final c in live) {
      byName.putIfAbsent(c.name.toLowerCase(), () => c);
    }

    for (final row in rows) {
      final id = row.read<String>('id');
      final legacy = row.read<String>('category_id');
      final resolved = byId[legacy] ?? byName[legacy.toLowerCase()];
      final existing = decodeIdList(row.read<String?>('category_ids'));

      if (resolved == null) {
        await into(localIdRepairs).insert(
          LocalIdRepairsCompanion.insert(
            entityTable: 'budgets',
            oldId: legacy,
            status: 'blocked',
            detail: Value(
              'Budget $id named a category that no longer exists. Its scope '
              '${existing.isEmpty ? 'is now empty, so it counts every category' : 'keeps its other categories'}.',
            ),
          ),
        );
        continue;
      }

      if (existing.contains(resolved.id)) continue;

      await customStatement(
        'UPDATE budgets SET category_ids = ?, updated_at = ?, '
        'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
        [
          jsonEncode([...existing, resolved.id]),
          DateTime.now().millisecondsSinceEpoch ~/ 1000,
          id,
        ],
      );
    }
  }

  /// A canonical 8-4-4-4-12 hexadecimal id, which is the only shape the backend
  /// will accept.
  static final RegExp _uuidPattern = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-'
    r'[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  static bool isSyncableId(String id) => _uuidPattern.hasMatch(id);

  /// Replaces unsyncable wallet ids, moving every local reference with them.
  ///
  /// Returns the old-to-new mapping so callers can repoint whatever lives
  /// outside the database.
  ///
  /// The whole thing runs in one transaction: a wallet whose id changed while
  /// its transactions still pointed at the old one would read as an empty
  /// wallet plus a pile of orphaned records, which is worse than the bug being
  /// fixed.
  ///
  /// **A wallet the server might already know is never touched.** Only
  /// `pendingCreate` rows are re-keyed, because those provably have not been
  /// uploaded. If an unsyncable id turns up in any other sync state, something
  /// happened that this migration cannot reason about — so it changes nothing
  /// and records a diagnostic instead. Guessing there could orphan the cloud
  /// copy of real financial data, and a stuck wallet is recoverable in a way
  /// that a severed one is not.
  Future<Map<String, String>> rekeyUnsyncedNonUuidWallets() async {
    return transaction(() async {
      final all = await select(wallets).get();
      final invalid = all.where((w) => !isSyncableId(w.id)).toList();
      if (invalid.isEmpty) return <String, String>{};

      final mapping = <String, String>{};
      final now = DateTime.now();

      for (final wallet in invalid) {
        if (wallet.syncStatus != SyncStatus.pendingCreate) {
          final alreadyLogged =
              await (select(localIdRepairs)
                    ..where((r) => r.oldId.equals(wallet.id))
                    ..where((r) => r.status.equals('blocked'))
                    ..limit(1))
                  .getSingleOrNull();
          if (alreadyLogged == null) {
            await into(localIdRepairs).insert(
              LocalIdRepairsCompanion.insert(
                entityTable: wallets.actualTableName,
                oldId: wallet.id,
                newId: const Value(null),
                status: 'blocked',
                detail: Value(
                  'Wallet "${wallet.name}" has an id the server cannot accept '
                  'but is in sync state ${wallet.syncStatus}, so the cloud may '
                  'already hold it. Left unchanged; needs manual review.',
                ),
                createdAt: Value(now),
              ),
            );
          }
          continue;
        }

        final newId = const Uuid().v4();
        mapping[wallet.id] = newId;

        // Children first, then the wallet itself. Foreign keys are off by
        // design (see beforeOpen), so ordering is a readability choice rather
        // than a constraint — but the transaction is what makes it safe.
        await customStatement(
          'UPDATE transactions SET wallet_id = ? WHERE wallet_id = ?',
          [newId, wallet.id],
        );
        await customStatement(
          'UPDATE objectives SET wallet_id = ? WHERE wallet_id = ?',
          [newId, wallet.id],
        );
        await _repointBudgetWalletIds(from: wallet.id, to: newId);

        // `sync_status` is deliberately not written: the row must stay a
        // pending create, and the guard trigger only watches writes to that
        // column anyway.
        await customStatement('UPDATE wallets SET id = ? WHERE id = ?', [
          newId,
          wallet.id,
        ]);

        await into(localIdRepairs).insert(
          LocalIdRepairsCompanion.insert(
            entityTable: wallets.actualTableName,
            oldId: wallet.id,
            newId: Value(newId),
            status: 'applied',
            detail: Value('Onboarding wallet "${wallet.name}" re-keyed.'),
            createdAt: Value(now),
          ),
        );
      }

      return mapping;
    });
  }

  /// Rewrites a wallet id inside every budget's `walletIds` JSON array.
  Future<void> _repointBudgetWalletIds({
    required String from,
    required String to,
  }) async {
    final affected = await budgetsReferencingWallets({from});
    for (final b in affected) {
      await _writeBudgetScope(
        b.id,
        BudgetsCompanion(
          walletIds: Value(
            jsonEncode(_replaceId(decodeIdList(b.walletIds), from, to)),
          ),
        ),
      );
    }
  }

  /// Re-keys this device has carried out but not yet applied outside the
  /// database.
  Future<List<LocalIdRepair>> unsettledIdRepairs() =>
      (select(localIdRepairs)
            ..where((r) => r.status.equals('applied'))
            ..where((r) => r.settledAt.isNull()))
          .get();

  /// Re-keys that were refused because the server may already hold the id.
  ///
  /// These are surfaced rather than retried: the data is intact and the
  /// resolution is a human decision.
  Future<List<LocalIdRepair>> blockedIdRepairs() =>
      (select(localIdRepairs)..where((r) => r.status.equals('blocked'))).get();

  /// Total repairs logged for wallets, so a test can prove a second open does
  /// not log the same one again.
  Future<int> allWalletRepairCount() async => (await (select(
    localIdRepairs,
  )..where((r) => r.entityTable.equals('wallets'))).get()).length;

  Future<void> markIdRepairSettled(int id) =>
      (update(localIdRepairs)..where((r) => r.id.equals(id))).write(
        LocalIdRepairsCompanion(settledAt: Value(DateTime.now())),
      );

  /// The data half of the schema-13 migration, separated from the schema half so
  /// it can be exercised directly. (Public for that reason only.)
  Future<void> applyV13DataMigrations() async {
    // --- 2. Retire the fixed system category UUIDs -----------------------
    //
    // Schema 12 gave Transfer and Balance Correction hard-coded ids. That is
    // unsafe going forward — the backend's category primary key is global, so a
    // shared id collides across users — but it must be retired WITHOUT breaking
    // rows the cloud already holds.
    //
    // The rule is therefore: re-key only a row the server has never seen.
    //
    // * `pendingCreate` — never uploaded. Safe to give a fresh random id; no
    //   cloud row references it. This covers every user except the single
    //   account that actually managed to push the fixed id (a global primary key
    //   means at most one can exist server-wide).
    // * anything else — the server has this row, and cloud transactions may
    //   reference it. Re-keying here would leave the device pointing at one id
    //   while the cloud points at another, and a later restore would hand back
    //   the stale relationship. The id is kept; only the slug is assigned, which
    //   is enough for cross-device identity from now on. The backend migration
    //   assigns the same slug to its copy.
    for (final (legacyId, slug) in const [
      (
        SystemCategories.legacyFixedTransferCategoryId,
        SystemCategories.transferKey,
      ),
      (
        SystemCategories.legacyFixedBalanceCorrectionCategoryId,
        SystemCategories.balanceCorrectionKey,
      ),
    ]) {
      final existing = await (select(
        categories,
      )..where((c) => c.id.equals(legacyId))).getSingleOrNull();
      if (existing == null) continue;

      if (existing.syncStatus != SyncStatus.pendingCreate) {
        // Known to the cloud: keep the id, just give it its identity.
        await (update(categories)..where((c) => c.id.equals(legacyId))).write(
          CategoriesCompanion(
            defaultKey: Value(slug),
            isDefault: const Value(true),
            syncStatus: const Value(SyncStatus.pendingUpdate),
            updatedAt: Value(DateTime.now()),
          ),
        );
        continue;
      }

      final freshId = const Uuid().v4();
      await customStatement(
        'UPDATE OR IGNORE categories SET id = ?, default_key = ?, '
        'is_default = 1, sync_status = ? WHERE id = ?',
        [freshId, slug, SyncStatus.pendingCreate, legacyId],
      );
      // Re-point children, preserving each row's create/delete sync state: a
      // never-uploaded transaction must stay a create, or the server would be
      // asked to update a row it has never seen and would refuse for ever.
      await repointTransactionsToCategory(
        fromCategoryId: legacyId,
        toCategoryId: freshId,
      );
      await _repointSubcategories(fromId: legacyId, toId: freshId);
      await customStatement(
        'UPDATE associated_titles SET category_id = ? WHERE category_id = ?',
        [freshId, legacyId],
      );
      // If the rename was ignored (a row already held the fresh id — effectively
      // impossible for a v4 UUID) the legacy row would linger; drop it rather
      // than leave a second claimant on the slug.
      await customStatement('DELETE FROM categories WHERE id = ?', [legacyId]);
    }

    // --- 3. Give pre-existing default categories their identity ----------
    //
    // Rows are matched on name AND direction (two built-ins are both called
    // "Loan"), and only rows flagged `is_default` are considered — the app sets
    // that flag, a user cannot, so it is what separates a built-in from a
    // user-created category that happens to share a name.
    //
    // When several rows match the same built-in, the first takes the slug and
    // the rest are MERGED into it rather than left behind. Leaving them would
    // have prevented future slug collisions while doing nothing about the
    // duplicates already on the user's screen, which is the defect this
    // migration exists to repair. Their transactions are re-filed onto the
    // survivor; nothing financial is deleted.
    final defaults =
        await (select(categories)
              ..where((c) => c.isDefault.equals(true))
              ..where((c) => c.defaultKey.isNull())
              ..where((c) => c.deletedAt.isNull())
              ..orderBy([
                (c) => OrderingTerm.asc(c.createdAt),
                (c) => OrderingTerm.asc(c.id),
              ]))
            .get();

    final claimedBy = <String, String>{
      for (final row
          in await (select(categories)
                ..where((c) => c.defaultKey.isNotNull())
                ..where((c) => c.deletedAt.isNull()))
              .get())
        row.defaultKey!: row.id,
    };

    for (final row in defaults) {
      final key = DefaultCategoryCatalog.keyForLegacyDefault(
        name: row.name,
        isIncome: row.isIncome,
      );
      // An unrecognised name is left alone: guessing would claim a category the
      // catalogue does not describe.
      if (key == null) continue;

      final incumbent = claimedBy[key];
      if (incumbent != null) {
        // Provably the same built-in as the incumbent: app-created (is_default)
        // and matching a catalogue entry on name and direction.
        await _absorbCategory(loser: row, survivorId: incumbent);
        continue;
      }

      claimedBy[key] = row.id;
      await (update(categories)..where((c) => c.id.equals(row.id))).write(
        CategoriesCompanion(
          defaultKey: Value(key),
          syncStatus: Value(
            row.syncStatus == SyncStatus.synced
                ? SyncStatus.pendingUpdate
                : row.syncStatus,
          ),
          updatedAt: Value(DateTime.now()),
        ),
      );
    }

    // --- 4. Collapse duplicates that already exist -----------------------
    await mergeDuplicateDefaultCategories();

    // --- 5. Normalise the transaction type spelling ----------------------
    await customStatement(
      "UPDATE transactions SET transaction_type = ? "
      "WHERE LOWER(REPLACE(transaction_type, '_', '')) = 'recurringinstance' "
      "AND transaction_type <> ?",
      [
        TransactionType.recurringInstance.storageValue,
        TransactionType.recurringInstance.storageValue,
      ],
    );
  }

  /// Every table whose rows are synchronized, and which therefore must never
  /// have a pending create downgraded into a pending update.
  ///
  /// Also the allow-list for anything that has to name one of these tables in
  /// SQL, so a table name never reaches a statement unchecked.
  static const List<String> syncedTableNames = [
    'transactions',
    'categories',
    'wallets',
    'budgets',
    'objectives',
    'payment_methods',
    'recurring_configs',
    'category_budget_limits',
    'associated_titles',
    'plans',
    'investments',
  ];

  /// Install a database-level guard: **a pending create can never become a
  /// pending update.**
  ///
  /// A row the server has never acknowledged is `pendingCreate`. Downgrading it
  /// to `pendingUpdate` makes every subsequent push ask the server to update a
  /// row that does not exist — which it answers with "not found", for ever. The
  /// record is then stranded on the device and can never reach the cloud.
  ///
  /// This is easy to cause by accident and invisible when it happens: any of a
  /// few dozen mutation helpers that hard-code `pendingUpdate` will do it, and
  /// one of them (`updateWalletBalance`) runs on *every transaction the user
  /// records*. A per-call-site convention would be forgotten by the next edit,
  /// so the rule is enforced by the database itself and applies to code that has
  /// not been written yet.
  ///
  /// Recursive triggers are off by default in SQLite, and the corrective write
  /// would not match the `WHEN` clause anyway, so this cannot loop.
  /// Indexes Drift cannot declare, installed wherever the database came from.
  ///
  /// A *partial* unique index has no `@TableIndex` equivalent, so it is absent
  /// from `allSchemaEntities` and `onCreate` never builds it. Creating it only
  /// in the schema-19 migration meant an upgraded store rejected a duplicate
  /// cap while a store created fresh at the current schema happily kept two —
  /// two installs of the same build enforcing different rules, with the fresh
  /// one then breaking the caps screen for good the first time it read them
  /// back. Running it from `beforeOpen` is the only place that covers both.
  /// Exposed for the test that proves a store holding duplicates is repaired
  /// on open rather than left unable to build the index for ever.
  @visibleForTesting
  Future<void> installPartialIndexesForTest() => _installPartialIndexes();

  Future<void> _installPartialIndexes() async {
    // Nothing below is needed once a store is in order, and finding that out
    // is a read. This used to delete, update and create on every single open —
    // three write locks taken to discover there was nothing to do, on a file
    // three isolates are writing to.
    final indexes = await _existingObjectNames('index');
    final hasIndex = indexes.contains('idx_category_budget_limits_pair');
    if (hasIndex && !await _hasDuplicateCategoryLimits()) return;

    // Duplicates first. A store that has already collected a pair would
    // otherwise fail to create the index on every open, for ever, which is a
    // worse outcome than the duplicates themselves. The most recently touched
    // row wins.
    const losers = '''
      SELECT id FROM category_budget_limits
       WHERE deleted_at IS NULL AND id NOT IN (
         SELECT id FROM (
           SELECT id, ROW_NUMBER() OVER (
             PARTITION BY budget_id, category_id ORDER BY updated_at DESC, id
           ) AS rank
           FROM category_budget_limits WHERE deleted_at IS NULL
         ) WHERE rank = 1
       )
    ''';

    // A loser the server has never been told about is dropped outright. It used
    // to be tombstoned like the rest, keeping a pending create as a pending
    // create so nothing was told to the server twice — so the row stayed as a
    // *create*, whose payload carries no deleted flag, and the very next sync
    // asked the server to create the cap this repair had just discarded.
    await customStatement(
      'DELETE FROM category_budget_limits '
      'WHERE sync_status = ${SyncStatus.pendingCreate} AND id IN ($losers)',
    );

    // The rest have reached the server and need it told they are gone.
    //
    // `updated_at` is deliberately left alone. A delete carries no last-write
    // comparison, so bumping it buys nothing — and the cap's timestamp is what
    // decides which of two devices' caps wins, so moving it to the moment of a
    // local repair would let housekeeping outrank a real edit.
    await customStatement('''
      UPDATE category_budget_limits SET
        deleted_at = strftime('%s', 'now'),
        sync_status = ${SyncStatus.pendingDelete}
      WHERE id IN ($losers)
    ''');

    if (hasIndex) return;

    await customStatement(
      'CREATE UNIQUE INDEX IF NOT EXISTS idx_category_budget_limits_pair '
      'ON category_budget_limits (budget_id, category_id) '
      'WHERE deleted_at IS NULL',
    );
  }

  /// Whether any budget holds two live caps on one category.
  ///
  /// A read, so the common case of a store that is already in order costs no
  /// write lock at all.
  Future<bool> _hasDuplicateCategoryLimits() async {
    final rows = await customSelect(
      'SELECT 1 FROM category_budget_limits WHERE deleted_at IS NULL '
      'GROUP BY budget_id, category_id HAVING COUNT(*) > 1 LIMIT 1',
    ).get();
    return rows.isNotEmpty;
  }

  /// The names of everything this store already has, of one `sqlite_master`
  /// kind — triggers or indexes.
  ///
  /// Read once so the installers below can write only what is missing. Opening
  /// a database should not take a write lock to re-assert three dozen objects
  /// that are already there: three isolates open these files, and a writer that
  /// finds one locked does not wait unless it is told to. Re-running
  /// `CREATE ... IF NOT EXISTS` looks free and is not — it still takes the lock
  /// to decide it has nothing to do.
  Future<Set<String>> _existingObjectNames(String kind) async {
    final rows = await customSelect(
      'SELECT name FROM sqlite_master WHERE type = ?',
      variables: [Variable<String>(kind)],
    ).get();
    return {for (final row in rows) row.read<String>('name')};
  }

  Future<void> _installSyncStatusGuards() async {
    final existing = await _existingObjectNames('trigger');

    for (final table in syncedTableNames) {
      if (existing.contains('trg_${table}_keep_pending_create')) continue;
      await customStatement('''
        CREATE TRIGGER IF NOT EXISTS trg_${table}_keep_pending_create
        AFTER UPDATE OF sync_status ON $table
        WHEN OLD.sync_status = ${SyncStatus.pendingCreate}
         AND NEW.sync_status = ${SyncStatus.pendingUpdate}
        BEGIN
          UPDATE $table SET sync_status = ${SyncStatus.pendingCreate}
          WHERE rowid = NEW.rowid;
        END;
      ''');
    }
  }

  /// Guarantees the single [localStoreMetas] row exists.
  Future<void> _ensureLocalStoreMetaRow() async {
    final existing = await select(localStoreMetas).getSingleOrNull();
    if (existing == null) {
      await into(localStoreMetas).insert(
        LocalStoreMetasCompanion.insert(updatedAt: Value(DateTime.now())),
        mode: InsertMode.insertOrIgnore,
      );
    }
  }

  // ============================================================
  // Local store ownership
  // ============================================================

  /// Backend user id that owns this database file, or null if never claimed.
  /// Queue every live row the server already has for one more upload, so it
  /// goes up again sealed (app 5.0). Returns how many rows were queued.
  ///
  /// `updated_at` moves to now: the server stamps its own time on every save,
  /// so a re-sent row carrying its old time would lose to the server's copy as
  /// stale and the readable version would stay there. Content is unchanged, so
  /// other devices taking the newer copy lose nothing.
  Future<int> requeueSyncedRowsForSealing() async {
    final nowSeconds = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    var queued = 0;
    await transaction(() async {
      for (final table in const [
        'wallets',
        'categories',
        'associated_titles',
        'payment_methods',
        'budgets',
        'category_budget_limits',
        'objectives',
        'plans',
        'investments',
        'transactions',
      ]) {
        queued += await customUpdate(
          'UPDATE $table SET sync_status = ${SyncStatus.pendingUpdate}, '
          'updated_at = ? '
          'WHERE sync_status = ${SyncStatus.synced} AND deleted_at IS NULL',
          variables: [Variable.withInt(nowSeconds)],
          updateKind: UpdateKind.update,
        );
      }
      queued += await customUpdate(
        'UPDATE recurring_configs SET sync_status = ${SyncStatus.pendingUpdate}, '
        'updated_at = ? WHERE sync_status = ${SyncStatus.synced}',
        variables: [Variable.withInt(nowSeconds)],
        updateKind: UpdateKind.update,
      );
    });
    return queued;
  }

  Future<String?> getLocalStoreOwnerUserId() async {
    await _ensureLocalStoreMetaRow();
    final row = await select(localStoreMetas).getSingleOrNull();
    return row?.ownerUserId;
  }

  /// The full ownership record for this store.
  Future<LocalStoreMeta?> getLocalStoreMeta() async {
    await _ensureLocalStoreMetaRow();
    return select(localStoreMetas).getSingleOrNull();
  }

  /// Bind this database to [userId].
  ///
  /// Claiming is one-way: an already-owned store cannot be silently re-claimed
  /// by a different account, because that is precisely how one user's records
  /// would end up being pushed under another user's credentials. Callers that
  /// genuinely need to hand the store over must clear it first via
  /// [releaseLocalStore].
  Future<void> claimLocalStore({required String userId, String? email}) async {
    await _ensureLocalStoreMetaRow();
    final current = await select(localStoreMetas).getSingleOrNull();
    if (current?.ownerUserId != null && current!.ownerUserId != userId) {
      throw StateError(
        'Local store already belongs to ${current.ownerUserId}; '
        'refusing to re-claim it for $userId.',
      );
    }
    await update(localStoreMetas).write(
      LocalStoreMetasCompanion(
        ownerUserId: Value(userId),
        ownerEmail: Value(email),
        claimedAt: Value(current?.claimedAt ?? DateTime.now()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Whether this store may be synchronized on behalf of [userId].
  ///
  /// An unclaimed store is allowed (it is about to be claimed); a store owned by
  /// somebody else is not.
  Future<bool> isLocalStoreUsableBy(String userId) async {
    final owner = await getLocalStoreOwnerUserId();
    return owner == null || owner == userId;
  }

  /// Wipe this store's financial data and detach it from its owner.
  ///
  /// This is the destructive "hand the device to another account" path and is
  /// only ever reached from an explicit, confirmed user action.
  Future<void> releaseLocalStore() async {
    await clearAllData();
    await _ensureLocalStoreMetaRow();
    await update(localStoreMetas).write(
      LocalStoreMetasCompanion(
        ownerUserId: const Value(null),
        ownerEmail: const Value(null),
        claimedAt: const Value(null),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  // ============================================================
  // Settings DAO methods
  // ============================================================
  Future<Setting?> getSettings() => select(settings).getSingleOrNull();

  /// Write the present columns of [entry] onto the row [statement] selects.
  ///
  /// Every `updateX(XCompanion)` below goes through here rather than through
  /// drift's `replace`, which was what they all used to call. `replace` writes
  /// the *whole* row: a column left `Value.absent()` is not skipped, it is set
  /// back to the column's declared default. Almost every caller builds a
  /// partial companion — the fields it means to change, plus whatever it
  /// happened to think of — so `replace` quietly undid the rest.
  ///
  /// It cost real data. Renaming an account reset its opening balance to zero,
  /// its position in the list, its exclude-from-total flag, and un-archived it;
  /// editing a credit or debt reset `paidAmount`, which is the record of how
  /// much of it had been settled. Worse, `replace` *throws* when a column that
  /// is required and has no default is absent, and the wallet notifier caught
  /// that into a field nothing reads — so closing an account did nothing at
  /// all, silently, and the UI said it had worked.
  ///
  /// `write` sets only what is present, which is what every caller already
  /// meant. Returns whether a row matched.
  Future<bool> _writeRow<T extends Table, D>(
    UpdateStatement<T, D> statement,
    Insertable<D> entry,
  ) async => await statement.write(entry) > 0;

  Future<int> insertSettings(SettingsCompanion entry) =>
      into(settings).insert(entry);

  Future<bool> updateSettings(SettingsCompanion entry) => _writeRow(
    update(settings)..where((t) => t.id.equals(entry.id.value)),
    entry,
  );

  // ============================================================
  // Transaction DAO methods
  // ============================================================
  Future<List<Transaction>> getAllTransactions() =>
      (select(transactions)..where((t) => t.deletedAt.isNull())).get();

  /// Get all transactions with category names via JOIN
  /// Returns a list of maps containing transaction data and resolved category info
  Future<List<Map<String, dynamic>>>
  getAllTransactionsWithCategoryName() async {
    final query = select(transactions).join([
      leftOuterJoin(
        categories,
        categories.id.equalsExp(transactions.categoryId),
      ),
    ]);

    query.where(transactions.deletedAt.isNull());
    query.orderBy([OrderingTerm.desc(transactions.date)]);

    final results = await query.get();
    return results.map((row) {
      final txn = row.readTable(transactions);
      final cat = row.readTableOrNull(categories);
      return {
        'transaction': txn,
        'categoryName': cat?.name ?? appL10n.txUncategorized,
        'categoryColor': cat?.color ?? '#808080',
        'categoryIconName': cat?.iconName ?? 'category',
      };
    }).toList();
  }

  /// One transaction with its category resolved, shaped like a row of
  /// [getAllTransactionsWithCategoryName]. Null when it is gone or deleted.
  ///
  /// Recording a single transaction used to re-read and re-map every
  /// transaction the user has ever had, because that was the only query that
  /// resolved category names.
  Future<Map<String, dynamic>?> getTransactionWithCategoryName(
    String id,
  ) async {
    final query = select(transactions).join([
      leftOuterJoin(
        categories,
        categories.id.equalsExp(transactions.categoryId),
      ),
    ])..where(transactions.id.equals(id) & transactions.deletedAt.isNull());

    final row = await query.getSingleOrNull();
    if (row == null) return null;

    final cat = row.readTableOrNull(categories);
    return {
      'transaction': row.readTable(transactions),
      'categoryName': cat?.name ?? appL10n.txUncategorized,
      'categoryColor': cat?.color ?? '#808080',
      'categoryIconName': cat?.iconName ?? 'category',
    };
  }

  /// Get transactions for export with resolved category and wallet names via JOIN
  Future<List<ExportTransaction>> getTransactionsForExport({
    DateTime? start,
    DateTime? end,
  }) async {
    final query = select(transactions).join([
      leftOuterJoin(
        categories,
        categories.id.equalsExp(transactions.categoryId),
      ),
      leftOuterJoin(wallets, wallets.id.equalsExp(transactions.walletId)),
    ]);

    query.where(transactions.deletedAt.isNull());
    if (start != null && end != null) {
      query.where(transactions.date.isBetweenValues(start, end));
    }
    query.orderBy([OrderingTerm.desc(transactions.date)]);

    final results = await query.get();
    return results.map((row) {
      final txn = row.readTable(transactions);
      final cat = row.readTableOrNull(categories);
      final wallet = row.readTableOrNull(wallets);
      return ExportTransaction(
        transaction: txn,
        categoryName: cat?.name ?? 'Uncategorized',
        walletName: wallet?.name ?? 'Unknown',
      );
    }).toList();
  }

  Future<Transaction?> findTransactionById(String id) =>
      (select(transactions)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<int> addTransaction(TransactionsCompanion entry) =>
      into(transactions).insert(entry);

  Future<bool> updateTransaction(TransactionsCompanion entry) => _writeRow(
    update(transactions)..where((t) => t.id.equals(entry.id.value)),
    entry,
  );

  Future<int> deleteTransaction(String id) =>
      (delete(transactions)..where((t) => t.id.equals(id))).go();

  /// Soft delete a transaction (sets deletedAt and marks for sync)
  /// Tombstone a transaction, leaving it recoverable from Recently Deleted.
  ///
  /// The deletion is always queued for the server, whatever the row's sync
  /// status was.
  ///
  /// It briefly was not: a row still marked pending-create was treated as one
  /// the server had never seen, and marked as having nothing to push. That
  /// reads `pendingCreate` as "the server does not have this", when it only
  /// means "the create has not been acknowledged" — which are different things
  /// exactly when it matters. Delete a transaction while its create is in
  /// flight, or while the response to that create is lost, and the row lives on
  /// in the cloud with nothing left on the device to say it should not.
  ///
  /// Queuing a delete the server may not need is safe now: a delete for a row
  /// it does not hold is answered as satisfied rather than as a conflict, so
  /// the change clears on the next sync instead of retrying for ever.
  ///
  /// A loan takes its repayments with it. Left behind, they would keep moving
  /// the balance for money that, as far as the record now says, was never lent
  /// or borrowed. They are tombstoned at the same instant as the loan, which is
  /// how [restoreTransaction] knows to bring exactly those back with it.
  Future<void> softDeleteTransaction(String id) async {
    final row = await findTransactionById(id);
    if (row == null) return;

    final now = DateTime.now();
    final tombstone = TransactionsCompanion(
      deletedAt: Value(now),
      syncStatus: const Value(SyncStatus.pendingDelete),
      updatedAt: Value(now),
    );

    await transaction(() async {
      await (update(
        transactions,
      )..where((t) => t.id.equals(id))).write(tombstone);
      await (update(transactions)..where(
            (t) => t.settlesTransactionId.equals(id) & t.deletedAt.isNull(),
          ))
          .write(tombstone);
      // An entry in another currency takes its fee with it; left behind, the
      // charge would keep reducing a balance for something no longer there.
      await (update(transactions)..where(
            (t) => t.feeForTransactionId.equals(id) & t.deletedAt.isNull(),
          ))
          .write(tombstone);
      await _shiftLoanRepaid(row, removing: true);
    });
  }

  /// Keep a loan's repaid amount in step when one of its repayments is
  /// deleted or put back.
  ///
  /// Deleting a repayment used to leave `paidAmount` where it was, so a loan
  /// whose only repayment had been removed still read as settled. A reversal
  /// moves it the other way. Clamped to the loan's own range, because rows
  /// from before the link existed may not add up to it exactly.
  Future<void> _shiftLoanRepaid(
    Transaction settlement, {
    required bool removing,
  }) async {
    final loanId = settlement.settlesTransactionId;
    if (loanId == null) return;
    final loan = await findTransactionById(loanId);
    if (loan == null || loan.deletedAt != null) return;

    final isCredit = loan.specialType == TransactionSpecialType.credit;
    final repays = settlement.isIncome == isCredit;
    final change = (repays ? 1 : -1) * (removing ? -1 : 1) * settlement.amount;
    final paid = (loan.paidAmount + change).clamp(0, loan.amount);
    if (paid == loan.paidAmount) return;

    await customStatement(
      'UPDATE transactions SET paid_amount = ?, updated_at = ?, '
      'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
      [paid, DateTime.now().millisecondsSinceEpoch ~/ 1000, loanId],
    );
  }

  /// How long a tombstoned row stays recoverable.
  ///
  /// Matches the server's own cleanup sweep and the wording on the Recently
  /// Deleted screen; all three have to agree or the screen promises something
  /// one of the other two takes away.
  static const Duration tombstoneRetention = Duration(days: 30);

  /// Remove tombstones past the retention window.
  ///
  /// Only rows with nothing left to say to the server: one still carrying a
  /// pending delete has not been acknowledged, and dropping it would leave the
  /// cloud copy alive with no local record that it should not be.
  Future<int> purgeExpiredTombstones({DateTime? now}) async {
    final cutoff = (now ?? DateTime.now()).subtract(tombstoneRetention);
    return (delete(transactions)..where(
          (t) =>
              t.deletedAt.isNotNull() &
              t.deletedAt.isSmallerThanValue(cutoff) &
              t.syncStatus.equals(SyncStatus.synced),
        ))
        .go();
  }

  /// Transactions deleted within the last [within], newest first.
  ///
  /// A soft delete leaves the row in place until the server confirms it and the
  /// cleanup sweep removes it, so the data to undo a mistake is already here.
  /// A separate list kept in shared preferences would not survive a reinstall
  /// and could not be trusted after a sync; this is just the table.
  Future<List<Transaction>> getRecentlyDeletedTransactions({
    Duration within = const Duration(days: 30),
  }) {
    final cutoff = DateTime.now().subtract(within);
    return (select(transactions)
          ..where((t) => t.deletedAt.isNotNull())
          ..where((t) => t.deletedAt.isBiggerThanValue(cutoff))
          ..orderBy([(t) => OrderingTerm.desc(t.deletedAt)]))
        .get();
  }

  /// Put a deleted transaction back.
  ///
  /// The row goes back to pending-create rather than pending-update when it had
  /// never reached the server: an update names a row the server has no record
  /// of, and would be rejected every time it was pushed.
  ///
  /// A loan's repayments come back with it — the ones deleted together with
  /// it, not ones the user had removed on their own before.
  Future<void> restoreTransaction(String id) async {
    final row = await findTransactionById(id);
    if (row == null) return;

    final deletedAt = row.deletedAt;
    final restoredIds = [
      id,
      if (deletedAt != null)
        for (final repayment
            in await (select(transactions)..where(
                  (t) =>
                      t.settlesTransactionId.equals(id) &
                      t.deletedAt.equals(deletedAt),
                ))
                .get())
          repayment.id,
      if (deletedAt != null)
        for (final fee
            in await (select(transactions)..where(
                  (t) =>
                      t.feeForTransactionId.equals(id) &
                      t.deletedAt.equals(deletedAt),
                ))
                .get())
          fee.id,
    ];

    await (update(transactions)..where((t) => t.id.isIn(restoredIds))).write(
      TransactionsCompanion(
        deletedAt: const Value(null),
        updatedAt: Value(DateTime.now()),
        // Always pendingCreate, never pendingUpdate.
        //
        // `softDeleteTransaction` writes pendingDelete over whatever the row
        // held, so by the time it can be restored there is no longer any
        // evidence of whether the server ever saw it. Guessing "update"
        // strands a never-uploaded row for ever: the server answers "not
        // found" to every retry, and the record can never leave the device.
        // A create for a row the server does hold is an accepted no-op that
        // also lifts the tombstone, so the asymmetry decides it — this is the
        // same reasoning written down for restoring a backup.
        syncStatus: const Value(SyncStatus.pendingCreate),
      ),
    );
    await _shiftLoanRepaid(row, removing: false);
  }

  /// @deprecated - Use getIncomeTransactions or getExpenseTransactions instead
  Future<List<Transaction>> getTransactionsByType(String type) =>
      (select(transactions)
            ..where((t) => t.type.equals(type))
            ..where((t) => t.deletedAt.isNull()))
          .get();

  /// Get all income transactions
  Future<List<Transaction>> getIncomeTransactions() =>
      (select(transactions)
            ..where((t) => t.isIncome.equals(true))
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.date)]))
          .get();

  /// Get all expense transactions
  Future<List<Transaction>> getExpenseTransactions() =>
      (select(transactions)
            ..where((t) => t.isIncome.equals(false))
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.date)]))
          .get();

  Future<List<Transaction>> getTransactionsByCategory(String categoryId) =>
      (select(transactions)
            ..where((t) => t.categoryId.equals(categoryId))
            ..where((t) => t.deletedAt.isNull()))
          .get();

  /// Get a single transaction by ID
  Future<Transaction?> getTransactionById(String id) =>
      (select(transactions)..where((t) => t.id.equals(id))).getSingleOrNull();

  Future<List<Transaction>> getTransactionsByDateRange(
    DateTime start,
    DateTime end,
  ) =>
      (select(transactions)
            ..where((t) => t.date.isBetweenValues(start, end))
            ..where((t) => t.deletedAt.isNull()))
          .get();

  Future<List<Transaction>> getTransactionsByWallet(String walletId) =>
      (select(transactions)
            ..where((t) => t.walletId.equals(walletId))
            ..where((t) => t.deletedAt.isNull()))
          .get();

  /// Get transactions that need to be synced
  Future<List<Transaction>> getPendingSyncTransactions() => (select(
    transactions,
  )..where((t) => t.syncStatus.isBiggerThanValue(0))).get();

  /// Get recurring transaction instances
  Future<List<Transaction>> getRecurringInstances(String recurringConfigId) =>
      (select(transactions)
            ..where((t) => t.recurringConfigId.equals(recurringConfigId))
            ..where((t) => t.deletedAt.isNull()))
          .get();

  /// The latest payment of a schedule that was recorded in another currency,
  /// counting the entry the schedule started from.
  Future<Transaction?> findLastForeignInSchedule(
    String recurringConfigId,
  ) async {
    final config = await findRecurringConfigById(recurringConfigId);
    return (select(transactions)
          ..where(
            (t) => config == null
                ? t.recurringConfigId.equals(recurringConfigId)
                : t.recurringConfigId.equals(recurringConfigId) |
                      t.id.equals(config.baseTransactionId),
          )
          ..where((t) => t.counterCurrency.isNotNull())
          ..where((t) => t.counterAmount.isBiggerThanValue(0))
          ..where((t) => t.deletedAt.isNull())
          ..orderBy([(t) => OrderingTerm.desc(t.date)])
          ..limit(1))
        .getSingleOrNull();
  }

  /// Scheduled payments that have fallen due and are waiting for the user to
  /// confirm or skip them — written by a schedule that asks first.
  Future<List<Transaction>> getPaymentsAwaitingConfirmation() =>
      (select(transactions)
            ..where(
              (t) => t.transactionType.equals(
                TransactionType.recurringInstance.storageValue,
              ),
            )
            ..where((t) => t.isPaid.equals(false))
            ..where((t) => t.skipPaid.equals(false))
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.asc(t.date)]))
          .get();

  /// Get upcoming (unpaid future) transactions
  Future<List<Transaction>> getUpcomingTransactions() =>
      (select(transactions)
            ..where((t) => t.isPaid.equals(false))
            ..where((t) => t.skipPaid.equals(false))
            ..where((t) => t.date.isBiggerThanValue(DateTime.now()))
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.asc(t.date)]))
          .get();

  /// Get overdue (unpaid past) transactions
  Future<List<Transaction>> getOverdueTransactions() =>
      (select(transactions)
            ..where((t) => t.isPaid.equals(false))
            ..where((t) => t.skipPaid.equals(false))
            ..where((t) => t.date.isSmallerThanValue(DateTime.now()))
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.asc(t.date)]))
          .get();

  /// Get credit transactions (money lent - they owe you)
  Future<List<Transaction>> getCreditTransactions() =>
      (select(transactions)
            ..where(
              (t) => t.specialType.equals(4),
            ) // TransactionSpecialType.credit index
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.date)]))
          .get();

  /// Get debt transactions (money borrowed - you owe them)
  Future<List<Transaction>> getDebtTransactions() =>
      (select(transactions)
            ..where(
              (t) => t.specialType.equals(5),
            ) // TransactionSpecialType.debt index
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.date)]))
          .get();

  /// Get all credit and debt transactions
  Future<List<Transaction>> getCreditDebtTransactions() async {
    final query = select(transactions)
      ..where(
        (t) => t.specialType.equals(4) | t.specialType.equals(5),
      ) // credit or debt
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.desc(t.date)]);
    return query.get();
  }

  /// Get unpaid credit/debt transactions
  Future<List<Transaction>> getUnpaidCreditDebtTransactions() async {
    final query = select(transactions)
      ..where(
        (t) => t.specialType.equals(4) | t.specialType.equals(5),
      ) // credit or debt
      ..where((t) => t.isPaid.equals(false))
      ..where((t) => t.deletedAt.isNull())
      ..orderBy([(t) => OrderingTerm.desc(t.date)]);
    return query.get();
  }

  /// Get subscription transactions
  Future<List<Transaction>> getSubscriptionTransactions() =>
      (select(transactions)
            ..where(
              (t) => t.specialType.equals(2),
            ) // TransactionSpecialType.subscription
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.date)]))
          .get();

  /// Mark transaction as paid
  ///
  /// [amount] records what was really charged, when that differs from what was
  /// expected — the norm for a card payment in another currency.
  Future<void> markTransactionAsPaid(
    String id, {
    DateTime? paymentDate,
    int? amount,
  }) async {
    final transaction = await findTransactionById(id);
    if (transaction == null) return;

    await (update(transactions)..where((t) => t.id.equals(id))).write(
      TransactionsCompanion(
        isPaid: const Value(true),
        amount: amount != null ? Value(amount) : const Value.absent(),
        originalDueDate: Value(transaction.originalDueDate ?? transaction.date),
        date: Value(paymentDate ?? DateTime.now()),
        syncStatus: Value(SyncStatus.markEdited(transaction.syncStatus)),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// Skip a scheduled occurrence.
  ///
  /// Sync-aware: it marks the row pending-update so the skip reaches other
  /// devices. A raw SQL update (which is what this used to be) changed the row
  /// without touching `syncStatus`, so the change was never pushed and the
  /// user's other device kept reminding them about an item they had dismissed.
  Future<void> skipTransaction(String id, {bool skipped = true}) async {
    await customStatement(
      'UPDATE transactions SET skip_paid = ?, updated_at = ?, '
      'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
      [skipped ? 1 : 0, DateTime.now().millisecondsSinceEpoch ~/ 1000, id],
    );
  }

  /// Mark transaction as unpaid
  ///
  /// [amount] puts back what was expected, when undoing a confirmation that
  /// recorded a different charge.
  Future<void> markTransactionAsUnpaid(String id, {int? amount}) async {
    final transaction = await findTransactionById(id);
    if (transaction == null) return;

    await (update(transactions)..where((t) => t.id.equals(id))).write(
      TransactionsCompanion(
        isPaid: const Value(false),
        amount: amount != null ? Value(amount) : const Value.absent(),
        // Restore original due date if available
        date: Value(transaction.originalDueDate ?? transaction.date),
        syncStatus: Value(SyncStatus.markEdited(transaction.syncStatus)),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  // ============================================================
  // Payment Method DAO methods
  // ============================================================
  Future<List<PaymentMethod>> getAllPaymentMethods() =>
      (select(paymentMethods)..where((p) => p.deletedAt.isNull())).get();

  Future<PaymentMethod?> findPaymentMethodById(String id) =>
      (select(paymentMethods)..where((p) => p.id.equals(id))).getSingleOrNull();

  Future<int> addPaymentMethod(PaymentMethodsCompanion entry) =>
      into(paymentMethods).insert(entry);

  Future<bool> updatePaymentMethod(PaymentMethodsCompanion entry) => _writeRow(
    update(paymentMethods)..where((t) => t.id.equals(entry.id.value)),
    entry,
  );

  Future<int> deletePaymentMethod(String id) =>
      (delete(paymentMethods)..where((p) => p.id.equals(id))).go();

  /// Soft delete a payment method (sets deletedAt and marks for sync)
  Future<void> softDeletePaymentMethod(String id) async {
    await (update(paymentMethods)..where((p) => p.id.equals(id))).write(
      PaymentMethodsCompanion(
        deletedAt: Value(DateTime.now()),
        syncStatus: const Value(SyncStatus.pendingDelete),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Future<List<PaymentMethod>> getDefaultPaymentMethods() =>
      (select(paymentMethods)
            ..where((p) => p.isDefault.equals(true))
            ..where((p) => p.deletedAt.isNull()))
          .get();

  // ============================================================
  // Budget DAO methods
  // ============================================================
  Future<List<Budget>> getAllBudgets() =>
      (select(budgets)..where((b) => b.deletedAt.isNull())).get();

  Future<Budget?> findBudgetById(String id) =>
      (select(budgets)..where((b) => b.id.equals(id))).getSingleOrNull();

  Future<int> addBudget(BudgetsCompanion entry) => into(budgets).insert(entry);

  Future<bool> updateBudget(BudgetsCompanion entry) => _writeRow(
    update(budgets)..where((t) => t.id.equals(entry.id.value)),
    entry,
  );

  // ============================================================
  // Category budget limit DAO methods
  // ============================================================

  /// Live caps inside [budgetId].
  Future<List<CategoryBudgetLimit>> getCategoryLimitsForBudget(
    String budgetId,
  ) => (select(
    categoryBudgetLimits,
  )..where((l) => l.budgetId.equals(budgetId) & l.deletedAt.isNull())).get();

  /// Set or replace the cap on [categoryId] within [budgetId].
  ///
  /// Upserts on the pair rather than the id, because that pair is what the user
  /// is choosing: setting a limit on a category that already has one is an
  /// edit, not a second limit.
  /// Adopt the server's id for a cap this device created under its own.
  ///
  /// A cap is one row per (budget, category); its id is an implementation
  /// detail. Two offline devices setting the same cap generate two ids for one
  /// logical row, and the server resolves that by natural key and reports which
  /// id won. The loser is dropped rather than tombstoned: it never existed
  /// anywhere but here, so there is nothing to tell the server about, and a
  /// tombstone would push a delete for an id the server has never held.
  ///
  /// When the winning row is not here yet — the usual case, since the next pull
  /// brings it — the local row is simply re-keyed, so the cap the user set does
  /// not vanish from the screen in the meantime.
  Future<void> adoptCategoryLimitId({
    required String localId,
    required String canonicalId,
  }) async {
    if (localId == canonicalId) return;

    await transaction(() async {
      final canonical = await (select(
        categoryBudgetLimits,
      )..where((l) => l.id.equals(canonicalId))).getSingleOrNull();

      if (canonical != null) {
        await (delete(
          categoryBudgetLimits,
        )..where((l) => l.id.equals(localId))).go();
        return;
      }

      await (update(
        categoryBudgetLimits,
      )..where((l) => l.id.equals(localId))).write(
        CategoryBudgetLimitsCompanion(
          id: Value(canonicalId),
          syncStatus: const Value(SyncStatus.synced),
        ),
      );
    });
  }

  Future<void> setCategoryLimit({
    required String budgetId,
    required String categoryId,
    required int amount,
    bool isPercent = false,
  }) async {
    // `getSingleOrNull` throws when a store holds more than one live row for
    // the pair, which a database created before the index was installed
    // everywhere can. Reading the newest instead degrades rather than breaking
    // the screen; `_installPartialIndexes` removes the duplicates on open.
    final matches =
        await (select(categoryBudgetLimits)
              ..where(
                (l) =>
                    l.budgetId.equals(budgetId) &
                    l.categoryId.equals(categoryId) &
                    l.deletedAt.isNull(),
              )
              ..orderBy([
                (l) => OrderingTerm(
                  expression: l.updatedAt,
                  mode: OrderingMode.desc,
                ),
              ]))
            .get();
    final existing = matches.isEmpty ? null : matches.first;

    if (existing == null) {
      await into(categoryBudgetLimits).insert(
        CategoryBudgetLimitsCompanion.insert(
          id: const Uuid().v4(),
          budgetId: budgetId,
          categoryId: categoryId,
          amount: amount,
          isPercent: Value(isPercent),
          syncStatus: const Value(SyncStatus.pendingCreate),
        ),
      );
      return;
    }

    await (update(
      categoryBudgetLimits,
    )..where((l) => l.id.equals(existing.id))).write(
      CategoryBudgetLimitsCompanion(
        amount: Value(amount),
        isPercent: Value(isPercent),
        updatedAt: Value(DateTime.now()),
        syncStatus: Value(SyncStatus.markEdited(existing.syncStatus)),
      ),
    );
  }

  Future<void> removeCategoryLimit(String id) async {
    await (update(categoryBudgetLimits)..where((l) => l.id.equals(id))).write(
      CategoryBudgetLimitsCompanion(
        deletedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value(SyncStatus.pendingDelete),
      ),
    );
  }

  /// Drop every cap belonging to [budgetId].
  ///
  /// Called when a budget is deleted: a cap on a budget that is gone has
  /// nothing left to cap, and the server would reject it for naming a budget
  /// that is not live.
  Future<void> removeCategoryLimitsForBudget(String budgetId) async {
    await customStatement(
      'UPDATE category_budget_limits SET deleted_at = ?, updated_at = ?, '
      'sync_status = ${SyncStatus.pendingDelete} '
      'WHERE budget_id = ? AND deleted_at IS NULL',
      [
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        budgetId,
      ],
    );
  }

  /// Drop every cap naming [categoryId], for the same reason.
  Future<void> removeCategoryLimitsForCategory(String categoryId) async {
    await customStatement(
      'UPDATE category_budget_limits SET deleted_at = ?, updated_at = ?, '
      'sync_status = ${SyncStatus.pendingDelete} '
      'WHERE category_id = ? AND deleted_at IS NULL',
      [
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        categoryId,
      ],
    );
  }

  /// Apply only the fields [changes] actually sets, and mark the row for sync.
  ///
  /// The alternative is `replace`, which needs a complete row: handing it a
  /// partial companion silently resets every column it does not mention, so an
  /// edit that only changed the name also wiped the amount and the scope. The
  /// status goes through [SyncStatus.markEditedSql] so an edit can never
  /// downgrade a create that has not been pushed yet.
  Future<void> writeBudget(String id, BudgetsCompanion changes) async {
    await (update(budgets)..where((b) => b.id.equals(id))).write(
      changes.copyWith(updatedAt: Value(DateTime.now())),
    );
    await customStatement(
      'UPDATE budgets SET sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
      [id],
    );
  }

  Future<int> deleteBudget(String id) =>
      (delete(budgets)..where((b) => b.id.equals(id))).go();

  /// Soft delete a budget (sets deletedAt and marks for sync)
  Future<void> softDeleteBudget(String id) async {
    await transaction(() async {
      await (update(budgets)..where((b) => b.id.equals(id))).write(
        BudgetsCompanion(
          deletedAt: Value(DateTime.now()),
          syncStatus: const Value(SyncStatus.pendingDelete),
          updatedAt: Value(DateTime.now()),
        ),
      );
      // A cap on a budget that is gone has nothing left to cap, and the server
      // rejects a limit naming a budget that is not live.
      await removeCategoryLimitsForBudget(id);
    });
  }

  Future<List<Budget>> getActiveBudgets() =>
      (select(budgets)
            ..where((b) => b.startDate.isSmallerThanValue(DateTime.now()))
            ..where(
              (b) =>
                  b.endDate.isNull() |
                  b.endDate.isBiggerThanValue(DateTime.now()),
            )
            ..where((b) => b.isArchived.equals(false))
            ..where((b) => b.deletedAt.isNull()))
          .get();

  Future<List<Budget>> getPinnedBudgets() =>
      (select(budgets)
            ..where((b) => b.isPinned.equals(true))
            ..where((b) => b.deletedAt.isNull()))
          .get();

  // ============================================================
  // Category DAO methods
  // ============================================================
  Future<List<Category>> getAllCategories() =>
      (select(categories)..where((c) => c.deletedAt.isNull())).get();

  Future<Category?> findCategoryById(String id) =>
      (select(categories)..where((c) => c.id.equals(id))).getSingleOrNull();

  /// Archive or bring back a category; see [Categories.isArchived].
  ///
  /// The two built-in system categories are the app's own bookkeeping and are
  /// never offered anyway, so they are left alone.
  /// Fold [sourceId] into [targetId]: everything filed under the source moves
  /// to the target, and the source goes.
  ///
  /// Two categories that mean the same thing — one brought in from somewhere
  /// else, one the app made — split a month's spending in half and show up
  /// twice in every picker. Merging moves the transactions, subcategories,
  /// budgets, budget caps and remembered titles in one database transaction,
  /// each marked for sync, then removes the source. The same fold sync uses for
  /// built-ins, so a merge reaches every device the way an edit would.
  ///
  /// Refused for the app's own bookkeeping categories, across income and
  /// spending (a merged category's history would change direction), and into a
  /// subcategory when the source has subcategories of its own: categories are
  /// one level deep.
  Future<void> mergeCategory({
    required String sourceId,
    required String targetId,
  }) async {
    if (sourceId == targetId) {
      throw ArgumentError(appL10n.commonCategoryMergeSelf);
    }
    final source = await findCategoryById(sourceId);
    final target = await findCategoryById(targetId);
    if (source == null ||
        target == null ||
        source.deletedAt != null ||
        target.deletedAt != null) {
      throw ArgumentError(appL10n.commonCategoryMergeMissing);
    }
    if (SystemCategoryKeys.all.contains(source.defaultKey) ||
        SystemCategoryKeys.all.contains(target.defaultKey)) {
      throw ArgumentError(appL10n.commonCategoryMergeSystem);
    }
    if (source.isIncome != target.isIncome) {
      throw ArgumentError(appL10n.commonCategoryMergeKinds);
    }
    final sourceHasChildren =
        await (select(categories)..where(
              (c) => c.mainCategoryId.equals(sourceId) & c.deletedAt.isNull(),
            ))
            .get()
            .then((rows) => rows.any((c) => c.id != targetId));
    if (target.mainCategoryId != null &&
        target.mainCategoryId != sourceId &&
        sourceHasChildren) {
      throw ArgumentError(appL10n.commonCategoryOneLevel);
    }

    await transaction(() async {
      // Merging a parent into one of its own subcategories: lift the target
      // out first, or re-parenting would make it its own parent.
      if (target.mainCategoryId == sourceId) {
        await (update(categories)..where((c) => c.id.equals(targetId))).write(
          CategoriesCompanion(
            mainCategoryId: const Value(null),
            syncStatus: Value(
              target.syncStatus == SyncStatus.pendingCreate
                  ? SyncStatus.pendingCreate
                  : SyncStatus.pendingUpdate,
            ),
            updatedAt: Value(DateTime.now()),
          ),
        );
      }
      await _absorbCategoryInner(loser: source, survivorId: targetId);
    });
  }

  /// How many live transactions are filed under each category, by id.
  ///
  /// Categories with none are absent. Read by the category screen so moving
  /// or deleting can say what it will touch before it touches it.
  Future<Map<String, int>> liveTransactionCountsByCategory() async {
    final rows = await customSelect(
      'SELECT category_id, COUNT(*) AS n FROM transactions '
      'WHERE deleted_at IS NULL AND category_id IS NOT NULL '
      'GROUP BY category_id',
      readsFrom: {transactions},
    ).get();
    return {
      for (final r in rows) r.read<String>('category_id'): r.read<int>('n'),
    };
  }

  /// Refile every live transaction in [sourceId] under [targetId], keeping
  /// both categories. Returns how many moved.
  ///
  /// Unlike [mergeCategory] the source stays, with its budgets and its
  /// subcategories: this is for "these were filed in the wrong place", not
  /// "these two are the same thing". Deleted rows stay where they were, so
  /// restoring one from Recently deleted puts it back where it was.
  ///
  /// Refused for the app's own bookkeeping categories in either direction, and
  /// across income and spending, for the same reasons a merge is.
  Future<int> moveCategoryTransactions({
    required String sourceId,
    required String targetId,
  }) async {
    if (sourceId == targetId) {
      throw ArgumentError(appL10n.commonCategoryMoveSame);
    }
    final source = await findCategoryById(sourceId);
    final target = await findCategoryById(targetId);
    if (source == null ||
        target == null ||
        source.deletedAt != null ||
        target.deletedAt != null) {
      throw ArgumentError(appL10n.commonCategoryMoveMissing);
    }
    if (SystemCategoryKeys.all.contains(source.defaultKey) ||
        SystemCategoryKeys.all.contains(target.defaultKey)) {
      throw ArgumentError(appL10n.commonCategoryMoveSystem);
    }
    if (source.isIncome != target.isIncome) {
      throw ArgumentError(appL10n.commonCategoryMoveKinds);
    }
    return transaction(() async {
      final moving =
          await (select(transactions)..where(
                (t) => t.categoryId.equals(sourceId) & t.deletedAt.isNull(),
              ))
              .get();
      if (moving.isEmpty) return 0;
      await customStatement(
        'UPDATE transactions SET category_id = ?, updated_at = ?, '
        'sync_status = ${SyncStatus.markEditedSql} '
        'WHERE category_id = ? AND deleted_at IS NULL',
        [targetId, DateTime.now().millisecondsSinceEpoch ~/ 1000, sourceId],
      );
      return moving.length;
    });
  }

  /// Put [id] inside [parentId], or back at the top level when it is null.
  ///
  /// Categories are one level deep, so the parent has to be a top-level
  /// category itself and [id] must not have subcategories of its own. Both have
  /// to be the same kind: a subcategory of an income category is income.
  Future<void> setCategoryParent(String id, String? parentId) async {
    final category = await findCategoryById(id);
    if (category == null || category.deletedAt != null) {
      throw ArgumentError(appL10n.commonCategoryGone);
    }
    if (SystemCategoryKeys.all.contains(category.defaultKey)) {
      throw ArgumentError(appL10n.commonCategoryParentSystem);
    }
    if (parentId == category.mainCategoryId) return;
    if (parentId != null) {
      if (parentId == id) {
        throw ArgumentError(appL10n.commonCategoryParentSelf);
      }
      final parent = await findCategoryById(parentId);
      if (parent == null || parent.deletedAt != null) {
        throw ArgumentError(appL10n.commonCategoryGone);
      }
      if (SystemCategoryKeys.all.contains(parent.defaultKey)) {
        throw ArgumentError(appL10n.commonCategoryParentIntoSystem);
      }
      if (parent.mainCategoryId != null) {
        throw ArgumentError(appL10n.commonCategoryOneLevel);
      }
      if (parent.isIncome != category.isIncome) {
        throw ArgumentError(appL10n.commonCategoryParentKinds);
      }
      final children =
          await (select(categories)..where(
                (c) => c.mainCategoryId.equals(id) & c.deletedAt.isNull(),
              ))
              .get();
      if (children.isNotEmpty) {
        throw ArgumentError(appL10n.commonCategoryHasChildren);
      }
    }
    await customStatement(
      'UPDATE categories SET main_category_id = ?, updated_at = ?, '
      'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
      [parentId, DateTime.now().millisecondsSinceEpoch ~/ 1000, id],
    );
  }

  Future<void> setCategoryArchived(String id, bool archived) async {
    final category = await findCategoryById(id);
    if (category == null ||
        SystemCategoryKeys.all.contains(category.defaultKey)) {
      return;
    }
    await customStatement(
      'UPDATE categories SET is_archived = ?, updated_at = ?, '
      'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
      [archived ? 1 : 0, DateTime.now().millisecondsSinceEpoch ~/ 1000, id],
    );
  }

  Future<int> addCategory(CategoriesCompanion entry) =>
      into(categories).insert(entry);

  Future<bool> updateCategory(CategoriesCompanion entry) => _writeRow(
    update(categories)..where((t) => t.id.equals(entry.id.value)),
    entry,
  );

  Future<int> deleteCategory(String id) =>
      (delete(categories)..where((c) => c.id.equals(id))).go();

  /// Soft delete a category (sets deletedAt and marks for sync)
  ///
  /// Budgets scoped to this category stop filtering on it. They are not foreign
  /// keys, so nothing else would remove the reference, and a budget pointing at
  /// a deleted category silently counts nothing.
  Future<void> softDeleteCategory(String id) async {
    await transaction(() async {
      // Its subcategories move up to the top level rather than going with it:
      // left pointing at a deleted parent they vanished from every list that
      // draws the tree, still holding transactions nobody could find.
      await customStatement(
        'UPDATE categories SET main_category_id = NULL, updated_at = ?, '
        'sync_status = ${SyncStatus.markEditedSql} '
        'WHERE main_category_id = ? AND deleted_at IS NULL',
        [DateTime.now().millisecondsSinceEpoch ~/ 1000, id],
      );
      await (update(categories)..where((c) => c.id.equals(id))).write(
        CategoriesCompanion(
          deletedAt: Value(DateTime.now()),
          syncStatus: const Value(SyncStatus.pendingDelete),
          updatedAt: Value(DateTime.now()),
        ),
      );
      await pruneCategoryFromBudgets(id);
      await removeCategoryLimitsForCategory(id);
    });
  }

  /// @deprecated - Use getIncomeCategories or getExpenseCategories instead
  Future<List<Category>> getCategoriesByType(String type) =>
      (select(categories)
            ..where((c) => c.type.equals(type))
            ..where((c) => c.deletedAt.isNull()))
          .get();

  /// Get income categories
  Future<List<Category>> getIncomeCategories() =>
      (select(categories)
            ..where((c) => c.isIncome.equals(true))
            ..where((c) => c.deletedAt.isNull())
            ..orderBy([(c) => OrderingTerm.asc(c.orderIndex)]))
          .get();

  /// Get expense categories
  Future<List<Category>> getExpenseCategories() =>
      (select(categories)
            ..where((c) => c.isIncome.equals(false))
            ..where((c) => c.deletedAt.isNull())
            ..orderBy([(c) => OrderingTerm.asc(c.orderIndex)]))
          .get();

  /// Get main categories (no parent)
  Future<List<Category>> getMainCategories() =>
      (select(categories)
            ..where((c) => c.mainCategoryId.isNull())
            ..where((c) => c.deletedAt.isNull())
            ..orderBy([(c) => OrderingTerm.asc(c.orderIndex)]))
          .get();

  /// Get subcategories for a main category
  Future<List<Category>> getSubcategories(String mainCategoryId) =>
      (select(categories)
            ..where((c) => c.mainCategoryId.equals(mainCategoryId))
            ..where((c) => c.deletedAt.isNull())
            ..orderBy([(c) => OrderingTerm.asc(c.orderIndex)]))
          .get();

  /// Ensure the built-in categories named by [specs] exist, keyed by slug.
  ///
  /// Seeding is **per slug**, not all-or-nothing: only the built-ins that are
  /// missing are inserted. That makes it safe to call repeatedly, and it means a
  /// device that has already pulled some of the account's categories from the
  /// cloud adds only what is genuinely absent instead of a fresh duplicate set.
  ///
  /// Rows are created **pending-create**, not `synced`. They are ordinary
  /// per-user categories as far as the backend is concerned, and the server
  /// requires a transaction's category to exist and belong to the caller — so a
  /// category that is never pushed makes every transaction referencing it
  /// unsyncable.
  ///
  /// Returns the slugs that were actually inserted.
  Future<List<String>> ensureDefaultCategories(
    List<DefaultCategorySpec> specs,
  ) async {
    final now = DateTime.now();
    final existingKeys = await liveDefaultKeys();
    // A built-in the user deleted stays deleted: seeding again on an offline
    // start brought it back. The app's own are always put back; they are
    // needed for transfers and corrections.
    final deletedKeys = {
      for (final c
          in await (select(categories)..where(
                (c) => c.deletedAt.isNotNull() & c.defaultKey.isNotNull(),
              ))
              .get())
        c.defaultKey!,
    };
    final inserted = <String>[];

    for (final spec in specs) {
      if (existingKeys.contains(spec.key)) continue;
      if (deletedKeys.contains(spec.key) &&
          !SystemCategoryKeys.all.contains(spec.key)) {
        continue;
      }
      await into(categories).insert(
        CategoriesCompanion(
          id: Value(const Uuid().v4()),
          name: Value(spec.name),
          iconName: Value(spec.iconName),
          color: Value(spec.colorCode),
          isIncome: Value(spec.isIncome),
          isDefault: const Value(true),
          defaultKey: Value(spec.key),
          orderIndex: Value(spec.orderIndex),
          createdAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value(SyncStatus.pendingCreate),
        ),
        mode: InsertMode.insertOrIgnore,
      );
      inserted.add(spec.key);
    }
    return inserted;
  }

  /// Slugs of every live built-in category currently in this store.
  Future<Set<String>> liveDefaultKeys() async {
    final rows =
        await (select(categories)
              ..where((c) => c.defaultKey.isNotNull())
              ..where((c) => c.deletedAt.isNull()))
            .get();
    return rows.map((c) => c.defaultKey!).toSet();
  }

  /// Ensure the internal system categories (Transfer, Balance Correction) exist.
  Future<void> ensureSystemCategoriesExist() =>
      ensureDefaultCategories(DefaultCategoryCatalog.system);

  /// The live category carrying [defaultKey], or null.
  Future<Category?> findCategoryByDefaultKey(String defaultKey) =>
      (select(categories)
            ..where((c) => c.defaultKey.equals(defaultKey))
            ..where((c) => c.deletedAt.isNull()))
          .getSingleOrNull();

  /// Resolve the id of a system category by slug, creating it if absent.
  ///
  /// Callers hold a slug rather than an id because the id is random per install
  /// — see [SystemCategories] for why a fixed id was unsafe.
  Future<String> requireSystemCategoryId(String defaultKey) async {
    final existing = await findCategoryByDefaultKey(defaultKey);
    if (existing != null) return existing.id;

    final spec = DefaultCategoryCatalog.byKey[defaultKey];
    if (spec == null) {
      throw ArgumentError('Unknown system category slug: $defaultKey');
    }
    await ensureDefaultCategories([spec]);

    final created = await findCategoryByDefaultKey(defaultKey);
    if (created == null) {
      throw StateError('Failed to provision system category $defaultKey');
    }
    return created.id;
  }

  /// The live fee recorded against [transferTransactionId], if any.
  /// The charge recorded for making a transfer, if there was one.
  ///
  /// [includeDeleted] is for putting a transfer back: the fee was tombstoned
  /// alongside the legs, so the restore has to be able to see it. Everywhere
  /// else only live rows are wanted, which is why that is the default.
  /// The live repayments (and reversals) recorded against a loan.
  Future<List<Transaction>> getSettlementsOf(String loanId) =>
      (select(transactions)
            ..where((t) => t.settlesTransactionId.equals(loanId))
            ..where((t) => t.deletedAt.isNull()))
          .get();

  /// What the credit/debt screen has always written in a repayment's notes,
  /// parsed back into which kind of loan it named and that loan's title.
  ///
  /// Kind is null for a reversal, which never said.
  static final _legacySettlementNote = RegExp(
    r'^(?:(?:Settlement|Partial payment) for (credit|debt)|'
    r'Reversal of repayments for): (.*)$',
    dotAll: true,
  );

  /// Link repayments written before [Transactions.settlesTransactionId] existed
  /// to the loan they repay.
  ///
  /// Those rows can only be recognised by the notes the credit/debt screen gave
  /// them, which name the kind of loan and its title. A repayment is matched to
  /// a live loan of that title on the same account, going the opposite way to
  /// what it repays (a reversal goes the same way). Where several loans share a
  /// title, the one made most recently before the repayment wins, then a
  /// matching category; a repayment with no candidate at all is left alone
  /// rather than guessed at — it keeps counting as ordinary income or spending,
  /// which is what it did before.
  ///
  /// Run by the schema-26 upgrade and after a restore, since a backup from an
  /// older build carries the same unlinked rows. Linking is a real correction
  /// of the record, so it is marked for sync. Looks before it writes.
  /// Take away the due date a loan was given only because it was made.
  ///
  /// The add screen set a loan's due date to the day the money moved, so every
  /// loan was overdue from the start: the forecast counted all of it as due
  /// today, every day, and "overdue" reminders went out for money a friend
  /// had not asked back. A loan with its due date on the day it was made never
  /// had a real one, so the date goes; one with a different date was set on
  /// purpose and stays, as do a plan's loans, which follow the plan.
  ///
  /// Run by the schema-31 upgrade and after a restore, since a backup from an
  /// older build carries the same dates. Marked for sync, so the server's copy
  /// loses them too. Returns how many loans it changed.
  Future<int> clearLoanDueDatesOnTheirDay() async {
    if (!await _tableExists('transactions')) return 0;
    final loanTypes =
        '(${TransactionSpecialType.credit.index}, '
        '${TransactionSpecialType.debt.index})';
    final rows = await customSelect(
      'SELECT id, date, original_due_date FROM transactions '
      'WHERE special_type IN $loanTypes AND plan_id IS NULL '
      'AND original_due_date IS NOT NULL',
    ).get();
    final ids = [
      for (final r in rows)
        if (_sameDay(
          DateTime.fromMillisecondsSinceEpoch(r.read<int>('date') * 1000),
          DateTime.fromMillisecondsSinceEpoch(
            r.read<int>('original_due_date') * 1000,
          ),
        ))
          r.read<String>('id'),
    ];
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    for (final id in ids) {
      await customStatement(
        'UPDATE transactions SET original_due_date = NULL, updated_at = ?, '
        'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
        [now, id],
      );
    }
    return ids.length;
  }

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Future<int> linkLegacySettlements() async {
    final orphans =
        await (select(transactions)..where(
              (t) =>
                  t.settlesTransactionId.isNull() &
                  t.deletedAt.isNull() &
                  (t.notes.like('Settlement for %') |
                      t.notes.like('Partial payment for %') |
                      t.notes.like('Reversal of repayments for: %')),
            ))
            .get();
    if (orphans.isEmpty) return 0;

    final loans =
        await (select(transactions)..where(
              (t) =>
                  t.deletedAt.isNull() &
                  t.specialType.isInValues([
                    TransactionSpecialType.credit,
                    TransactionSpecialType.debt,
                  ]),
            ))
            .get();

    var linked = 0;
    for (final orphan in orphans) {
      final match = _legacySettlementNote.firstMatch(orphan.notes!);
      if (match == null) continue;
      final kind = match.group(1);
      final title = match.group(2)!;
      final isReversal = kind == null;

      final candidates = loans.where((loan) {
        if (loan.title != title || loan.walletId != orphan.walletId) {
          return false;
        }
        final isCredit = loan.specialType == TransactionSpecialType.credit;
        if (kind != null && (kind == 'credit') != isCredit) return false;
        // Being repaid on a credit is money in; on a debt, money out. A
        // reversal undoes that, so it goes the other way.
        return orphan.isIncome == (isCredit != isReversal);
      }).toList();
      if (candidates.isEmpty) continue;

      int rank(Transaction loan) =>
          (loan.date.isAfter(orphan.date) ? 0 : 2) +
          (loan.categoryId == orphan.categoryId ? 1 : 0);
      candidates.sort((a, b) {
        final byRank = rank(b).compareTo(rank(a));
        if (byRank != 0) return byRank;
        // Among loans made before it, the latest; among later ones, the
        // earliest — either way, the nearest in time.
        return rank(a) >= 2
            ? b.date.compareTo(a.date)
            : a.date.compareTo(b.date);
      });

      await customStatement(
        'UPDATE transactions SET settles_transaction_id = ?, updated_at = ?, '
        'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
        [
          candidates.first.id,
          DateTime.now().millisecondsSinceEpoch ~/ 1000,
          orphan.id,
        ],
      );
      linked++;
    }
    return linked;
  }

  Future<Transaction?> findFeeForTransfer(
    String transferTransactionId, {
    bool includeDeleted = false,
  }) {
    final q = select(transactions)
      ..where((t) => t.feeForTransactionId.equals(transferTransactionId))
      ..limit(1);
    if (!includeDeleted) q.where((t) => t.deletedAt.isNull());
    return q.getSingleOrNull();
  }

  /// Collapse duplicate built-in categories down to one row per slug.
  ///
  /// Two rows sharing a `defaultKey` are *provably* the same built-in category,
  /// which is what makes an automatic merge safe here. User-created categories
  /// have a null slug and are never touched, even when their names match a
  /// built-in.
  ///
  /// The survivor is chosen deterministically so every device converges on the
  /// same row: an already-synced copy wins over a local-only one (the synced copy
  /// is the one the server holds), and ties break on the lexicographically
  /// smallest id. Losers have their transactions and subcategories re-pointed at
  /// the survivor, lose their slug (so they no longer claim the built-in), and
  /// are tombstoned for sync.
  ///
  /// Returns the number of duplicate rows merged away.
  Future<int> mergeDuplicateDefaultCategories() async {
    final rows =
        await (select(categories)
              ..where((c) => c.defaultKey.isNotNull())
              ..where((c) => c.deletedAt.isNull()))
            .get();

    final byKey = <String, List<Category>>{};
    for (final row in rows) {
      byKey.putIfAbsent(row.defaultKey!, () => []).add(row);
    }

    var merged = 0;
    for (final entry in byKey.entries) {
      if (entry.value.length < 2) continue;

      final candidates = [...entry.value]
        ..sort((a, b) {
          final aSynced = a.syncStatus == SyncStatus.synced ? 0 : 1;
          final bSynced = b.syncStatus == SyncStatus.synced ? 0 : 1;
          if (aSynced != bSynced) return aSynced - bSynced;
          return a.id.compareTo(b.id);
        });

      final survivor = candidates.first;
      for (final loser in candidates.skip(1)) {
        await _absorbCategory(loser: loser, survivorId: survivor.id);
        merged++;
      }
    }
    return merged;
  }

  /// Move every transaction filed under [fromCategoryId] to [toCategoryId],
  /// advancing each row's sync state **without ever downgrading a create into an
  /// update**.
  ///
  /// This distinction is load-bearing. A transaction the server has never seen
  /// is `pendingCreate`; rewriting it to `pendingUpdate` makes the next push ask
  /// the server to update a row that does not exist, which the server correctly
  /// answers with "not found" — for ever. The record would sit pending on the
  /// device and never reach the cloud. That is exactly the state a brand-new
  /// device is in when it records transactions against its own provisional
  /// default categories before its first pull, so it is the common case rather
  /// than an edge case.
  ///
  /// Rows already tombstoned (`pendingDelete`) keep that state too: a re-file is
  /// not a resurrection.
  Future<void> repointTransactionsToCategory({
    required String fromCategoryId,
    required String toCategoryId,
  }) async {
    final now = DateTime.now();

    await customStatement(
      'UPDATE transactions SET category_id = ?, updated_at = ?, '
      'sync_status = ${SyncStatus.markEditedSql} WHERE category_id = ?',
      [toCategoryId, now.millisecondsSinceEpoch ~/ 1000, fromCategoryId],
    );
  }

  /// Re-parent subcategories, preserving create/delete sync state for the same
  /// reason as [repointTransactionsToCategory].
  Future<void> _repointSubcategories({
    required String fromId,
    required String toId,
  }) async {
    final now = DateTime.now();

    await customStatement(
      'UPDATE categories SET main_category_id = ?, updated_at = ?, '
      'sync_status = ${SyncStatus.markEditedSql} WHERE main_category_id = ?',
      [toId, now.millisecondsSinceEpoch ~/ 1000, fromId],
    );
  }

  /// Fold a local duplicate of a built-in category into the canonical row.
  ///
  /// Called when a pulled category arrives carrying a `defaultKey` this device
  /// already has under a different id — i.e. this device seeded its own
  /// provisional defaults before it saw the account's cloud data. The server
  /// copy is canonical, so the local one is absorbed: its transactions,
  /// subcategories, and learned titles are re-pointed, and only then is it
  /// removed. Nothing financial is deleted.
  ///
  /// Doing this *before* the insert is what lets the canonical row land at all:
  /// the unique index on `default_key` would otherwise reject it while the
  /// provisional row still claims the slug, which failed the whole pull.
  Future<void> absorbDuplicateDefaultCategory({
    required String loserId,
    required String survivorId,
  }) async {
    final loser = await findCategoryById(loserId);
    if (loser == null || loserId == survivorId) return;
    await _absorbCategory(loser: loser, survivorId: survivorId);
  }

  // ==================== BUDGET SCOPE REFERENCES ====================
  //
  // A budget scopes itself to wallets and categories by id: `walletIds` and
  // `categoryIds`, both JSON arrays, plus the older single `categoryId`. None
  // of them is a foreign key, so nothing in the database keeps them honest — a
  // reference can outlive the row it names, and the only symptom is a budget
  // that quietly stops counting the transactions it is supposed to count. No
  // error, no conflict; just a progress bar that never moves and alerts that
  // never fire.
  //
  // The helpers below are what keep those references true when a category is
  // merged away, or when a wallet or category is deleted.

  /// Decodes one of a budget's JSON id lists, tolerating anything malformed.
  ///
  /// A budget with an unreadable list is not worth failing a merge or a sync
  /// over; it is treated as scoping nothing, which is how the rest of the app
  /// already reads an empty list. (The server's column is `jsonb`, so malformed
  /// JSON cannot reach the cloud in the first place — SQLite has no such type,
  /// hence the tolerance here.)
  static List<String> decodeIdList(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded.whereType<String>().toList();
    } on FormatException {
      return const [];
    }
  }

  /// Every category id a budget scopes itself to.
  ///
  /// One place, since schema 18. A budget used to keep a second, single
  /// category alongside this list, and that one was what the calculations
  /// actually read — while the create form filled it with the category's *name*
  /// instead of its id, so nothing ever matched.
  static Set<String> budgetCategoryReferences(Budget b) =>
      decodeIdList(b.categoryIds).toSet();

  /// Every wallet id a budget refers to.
  static Set<String> budgetWalletReferences(Budget b) =>
      decodeIdList(b.walletIds).toSet();

  /// Live budgets whose scope names any of [ids], in either dimension.
  Future<List<Budget>> _budgetsReferencing(
    Set<String> ids,
    Set<String> Function(Budget) referencesOf,
  ) async {
    if (ids.isEmpty) return const [];
    final all = await (select(
      budgets,
    )..where((b) => b.deletedAt.isNull())).get();
    return all.where((b) => referencesOf(b).any(ids.contains)).toList();
  }

  Future<List<Budget>> budgetsReferencingCategories(Set<String> categoryIds) =>
      _budgetsReferencing(categoryIds, budgetCategoryReferences);

  Future<List<Budget>> budgetsReferencingWallets(Set<String> walletIds) =>
      _budgetsReferencing(walletIds, budgetWalletReferences);

  /// Writes a budget's rewritten scope, preserving its sync state.
  ///
  /// Sync state goes through [SyncStatus.markEdited]: a budget the server has
  /// never seen stays a pending create, because downgrading it to an update
  /// would make it permanently unsyncable.
  Future<void> _writeBudgetScope(
    String budgetId,
    BudgetsCompanion scope,
  ) async {
    await (update(budgets)..where((t) => t.id.equals(budgetId))).write(
      scope.copyWith(updatedAt: Value(DateTime.now())),
    );
    await customStatement(
      'UPDATE budgets SET sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
      [budgetId],
    );
  }

  /// Rewrites [ids] with [from] replaced by [to], collapsing a duplicate.
  static List<String> _replaceId(List<String> ids, String from, String to) {
    final rewritten = <String>[];
    for (final id in ids) {
      final next = id == from ? to : id;
      if (!rewritten.contains(next)) rewritten.add(next);
    }
    return rewritten;
  }

  /// Rewrites every budget reference from [fromCategoryId] to [toCategoryId].
  ///
  /// Both storage locations are updated together, in one transaction, so a
  /// budget can never be left scoped half to the old category and half to the
  /// new one. If the budget already names the survivor, the two references
  /// collapse into one rather than the survivor appearing twice.
  Future<void> repointBudgetsToCategory({
    required String fromCategoryId,
    required String toCategoryId,
  }) async {
    if (fromCategoryId == toCategoryId) return;
    await transaction(() async {
      for (final b in await budgetsReferencingCategories({fromCategoryId})) {
        await _writeBudgetScope(
          b.id,
          BudgetsCompanion(
            categoryIds: Value(
              jsonEncode(
                _replaceId(
                  decodeIdList(b.categoryIds),
                  fromCategoryId,
                  toCategoryId,
                ),
              ),
            ),
          ),
        );
      }
    });
  }

  /// Drops [categoryId] from every budget that scopes itself to it.
  ///
  /// Called when a category is deleted. A budget keeps existing — the user
  /// deleted a category, not a budget — it simply stops filtering on something
  /// that is no longer there. Leaving the reference behind would mean the
  /// budget silently matches nothing, and would also make it unpushable, since
  /// the server checks that budget categories are live.
  Future<void> pruneCategoryFromBudgets(String categoryId) async {
    await transaction(() async {
      for (final b in await budgetsReferencingCategories({categoryId})) {
        await _writeBudgetScope(
          b.id,
          BudgetsCompanion(
            categoryIds: Value(
              jsonEncode(
                decodeIdList(
                  b.categoryIds,
                ).where((id) => id != categoryId).toList(),
              ),
            ),
          ),
        );
      }
    });
  }

  /// Drops [walletId] from every budget that scopes itself to it.
  ///
  /// The same reasoning as [pruneCategoryFromBudgets]. A budget scoped only to
  /// a deleted wallet becomes scoped to no wallet, which the app reads as "all
  /// wallets" — a visible widening rather than a silent zero, and the honest
  /// outcome once the wallet it named is gone.
  Future<void> pruneWalletFromBudgets(String walletId) async {
    await transaction(() async {
      for (final b in await budgetsReferencingWallets({walletId})) {
        await _writeBudgetScope(
          b.id,
          BudgetsCompanion(
            walletIds: Value(
              jsonEncode(
                decodeIdList(
                  b.walletIds,
                ).where((id) => id != walletId).toList(),
              ),
            ),
          ),
        );
      }
    });
  }

  /// Drops budget references to wallets and categories that no longer exist or
  /// are tombstoned.
  ///
  /// Returns the number of budgets changed. Used by the schema-14 migration to
  /// clean up references left behind by builds that did not prune on delete.
  Future<int> pruneDeadBudgetReferences() async {
    return transaction(() async {
      final liveCategories = {
        for (final c in await (select(
          categories,
        )..where((c) => c.deletedAt.isNull())).get())
          c.id,
      };
      final liveWallets = {
        for (final w in await (select(
          wallets,
        )..where((w) => w.deletedAt.isNull())).get())
          w.id,
      };
      final all = await (select(
        budgets,
      )..where((b) => b.deletedAt.isNull())).get();

      var changed = 0;
      for (final b in all) {
        final categoryIds = decodeIdList(b.categoryIds);
        final walletIds = decodeIdList(b.walletIds);
        final keptCategories = categoryIds
            .where(liveCategories.contains)
            .toList();
        final keptWallets = walletIds.where(liveWallets.contains).toList();

        if (keptCategories.length == categoryIds.length &&
            keptWallets.length == walletIds.length) {
          continue;
        }

        await _writeBudgetScope(
          b.id,
          BudgetsCompanion(
            categoryIds: Value(jsonEncode(keptCategories)),
            walletIds: Value(jsonEncode(keptWallets)),
          ),
        );
        changed++;
      }
      return changed;
    });
  }

  // ==================== LEGACY CATEGORY RECONCILIATION ====================

  /// Every open or answered reconciliation question, oldest first.
  Future<List<CategoryReconciliation>> allCategoryReconciliations() => (select(
    categoryReconciliations,
  )..orderBy([(r) => OrderingTerm(expression: r.detectedAt)])).get();

  /// Questions the user has not answered yet.
  Future<List<CategoryReconciliation>> unresolvedCategoryReconciliations() =>
      (select(categoryReconciliations)
            ..where((r) => r.resolutionKind.isNull())
            ..orderBy([(r) => OrderingTerm(expression: r.detectedAt)]))
          .get();

  Stream<List<CategoryReconciliation>> watchCategoryReconciliations() =>
      (select(
        categoryReconciliations,
      )..orderBy([(r) => OrderingTerm(expression: r.detectedAt)])).watch();

  Future<CategoryReconciliation?> findCategoryReconciliation(
    String defaultKey,
  ) =>
      (select(categoryReconciliations)
            ..where((r) => r.defaultKey.equals(defaultKey))
            ..limit(1))
          .getSingleOrNull();

  /// Categories that must not be pushed because the server is still waiting on
  /// the user to say what they are.
  ///
  /// Pushing one again would simply be rejected again — every sync, forever —
  /// so the record is held back instead. It keeps its `pendingCreate` status
  /// throughout; nothing here downgrades or discards it.
  Future<Set<String>> blockedProvisionalCategoryIds() async {
    final rows = await unresolvedCategoryReconciliations();
    return rows.map((r) => r.provisionalCategoryId).toSet();
  }

  /// Provisional categories whose fate is not settled yet — including ones the
  /// user has answered but whose answer has not reached the server.
  ///
  /// Nothing may be pushed *referencing* one of these. If the answer turns out
  /// to be "adopt the existing category", the provisional id is one the server
  /// will never hold, and a record uploaded against it would point at nothing.
  Future<Set<String>> unsettledProvisionalCategoryIds() async {
    final rows = await allCategoryReconciliations();
    return rows.map((r) => r.provisionalCategoryId).toSet();
  }

  /// Records a question the server asked, without ever overwriting an answer.
  ///
  /// A re-detection is expected: until the answer has been pushed and applied
  /// the client keeps holding the provisional category back, and any sync that
  /// does get through can raise the same question again. Refreshing the
  /// candidate list is useful; clearing the user's decision is not.
  Future<void> recordCategoryReconciliation({
    required String defaultKey,
    required String provisionalCategoryId,
    required String catalogName,
    required bool catalogIsIncome,
    required String candidatesJson,
  }) async {
    final existing = await findCategoryReconciliation(defaultKey);
    final now = DateTime.now();
    if (existing != null) {
      await (update(
        categoryReconciliations,
      )..where((r) => r.defaultKey.equals(defaultKey))).write(
        CategoryReconciliationsCompanion(
          provisionalCategoryId: Value(provisionalCategoryId),
          catalogName: Value(catalogName),
          catalogIsIncome: Value(catalogIsIncome),
          candidatesJson: Value(candidatesJson),
        ),
      );
      return;
    }
    await into(categoryReconciliations).insert(
      CategoryReconciliationsCompanion.insert(
        defaultKey: defaultKey,
        provisionalCategoryId: provisionalCategoryId,
        catalogName: catalogName,
        catalogIsIncome: catalogIsIncome,
        candidatesJson: candidatesJson,
        detectedAt: now,
      ),
    );
  }

  /// Stores the user's decision. The next push carries it to the server.
  Future<void> resolveCategoryReconciliation({
    required String defaultKey,
    required String kind,
    String? candidateId,
  }) =>
      (update(
        categoryReconciliations,
      )..where((r) => r.defaultKey.equals(defaultKey))).write(
        CategoryReconciliationsCompanion(
          resolutionKind: Value(kind),
          resolutionCandidateId: Value(candidateId),
          resolvedAt: Value(DateTime.now()),
        ),
      );

  /// Puts a question back to the user after their answer stopped being
  /// applicable — the category they picked was deleted or claimed elsewhere.
  ///
  /// The row stays, so the provisional category stays held back; only the
  /// decision is cleared.
  Future<void> reopenCategoryReconciliation(String defaultKey) =>
      (update(
        categoryReconciliations,
      )..where((r) => r.defaultKey.equals(defaultKey))).write(
        const CategoryReconciliationsCompanion(
          resolutionKind: Value(null),
          resolutionCandidateId: Value(null),
          resolvedAt: Value(null),
        ),
      );

  /// Drops the question once the server has acted on the answer.
  Future<void> clearCategoryReconciliation(String defaultKey) => (delete(
    categoryReconciliations,
  )..where((r) => r.defaultKey.equals(defaultKey))).go();

  /// Hands a built-in slug back, so another row can take it.
  ///
  /// `idx_categories_default_key` is unique, so the provisional copy has to let
  /// go before the adopted category can claim the slug. Only the slug is
  /// touched — the row itself is about to be folded into the survivor, which is
  /// what carries its transactions across.
  Future<void> releaseDefaultKey(String categoryId) =>
      (update(categories)..where((c) => c.id.equals(categoryId))).write(
        const CategoriesCompanion(defaultKey: Value(null)),
      );

  /// Makes sure the category the server says now owns [defaultKey] exists
  /// locally, so the provisional copy has somewhere to be folded into.
  ///
  /// The adopted row is server state the moment the adoption is applied, so it
  /// is inserted as already-synced. If this device happens to hold it already —
  /// it may have pulled it as an ordinary category before the slug existed —
  /// only the identity fields are set, because the user's own name, colour, and
  /// icon are not this operation's business.
  Future<void> materializeAdoptedCategory({
    required String id,
    required String defaultKey,
    required String name,
    required bool isIncome,
    required String iconName,
    required String colorCode,
    required int orderIndex,
  }) async {
    final existing = await findCategoryById(id);
    final now = DateTime.now();
    if (existing != null) {
      await (update(categories)..where((c) => c.id.equals(id))).write(
        CategoriesCompanion(
          defaultKey: Value(defaultKey),
          isDefault: const Value(true),
          deletedAt: const Value(null),
        ),
      );
      return;
    }
    await into(categories).insert(
      CategoriesCompanion.insert(
        id: id,
        name: name,
        color: Value(colorCode),
        iconName: Value(iconName),
        isIncome: Value(isIncome),
        isDefault: const Value(true),
        defaultKey: Value(defaultKey),
        orderIndex: Value(orderIndex),
        createdAt: Value(now),
        updatedAt: Value(now),
        syncStatus: const Value(SyncStatus.synced),
      ),
    );
  }

  /// Re-point everything that referenced [loser] at [survivorId], then tombstone
  /// the loser. No financial record is deleted — only re-filed.
  Future<void> _absorbCategory({
    required Category loser,
    required String survivorId,
  }) async {
    // One transaction for the whole fold. Every reference to the loser has to
    // move together with the row disappearing — a budget left scoped to a
    // category that no longer exists does not fail loudly, it just silently
    // stops counting, and the user finds out from a progress bar that is wrong.
    await transaction(() async {
      await _absorbCategoryInner(loser: loser, survivorId: survivorId);
    });
  }

  Future<void> _absorbCategoryInner({
    required Category loser,
    required String survivorId,
  }) async {
    final now = DateTime.now();

    await repointTransactionsToCategory(
      fromCategoryId: loser.id,
      toCategoryId: survivorId,
    );

    await _repointSubcategories(fromId: loser.id, toId: survivorId);

    await repointBudgetsToCategory(
      fromCategoryId: loser.id,
      toCategoryId: survivorId,
    );

    await (update(associatedTitles)
          ..where((a) => a.categoryId.equals(loser.id)))
        .write(AssociatedTitlesCompanion(categoryId: Value(survivorId)));
    // Associated titles sync now; this code predates that and only rewrote the
    // id, so the repointing never left the device and the server kept filing
    // those titles under a category that no longer exists.
    await customStatement(
      'UPDATE associated_titles SET sync_status = ${SyncStatus.markEditedSql}, '
      'updated_at = ? WHERE category_id = ?',
      [now.millisecondsSinceEpoch ~/ 1000, survivorId],
    );

    await _repointCategoryLimits(fromId: loser.id, toId: survivorId, now: now);

    if (loser.syncStatus == SyncStatus.pendingCreate) {
      // The server has never seen this row, so there is nothing to tombstone —
      // and leaving a pending-create duplicate would upload it after the merge.
      await (delete(categories)..where((c) => c.id.equals(loser.id))).go();
      return;
    }

    await (update(categories)..where((c) => c.id.equals(loser.id))).write(
      CategoriesCompanion(
        // Give up the slug: this row no longer represents the built-in, and the
        // unique index would otherwise keep it reserved.
        defaultKey: const Value(null),
        deletedAt: Value(now),
        syncStatus: const Value(SyncStatus.pendingDelete),
        updatedAt: Value(now),
      ),
    );
  }

  /// Move the losing category's budget caps onto the survivor.
  ///
  /// Absorption used to leave them behind entirely: the losing category row was
  /// removed and every cap pointing at it was orphaned — pointing at an id that
  /// no longer exists, rejected by the server's reference check on every push,
  /// and therefore pending for ever.
  ///
  /// When both categories cap the same budget the two rows cannot both survive,
  /// because a budget holds one cap per category. The survivor's row is kept and
  /// the larger of the two limits is taken: a merge is not the place to quietly
  /// tighten a cap the user set, and a cap that shrinks on its own reads as the
  /// budget being broken rather than as the merge having done it.
  Future<void> _repointCategoryLimits({
    required String fromId,
    required String toId,
    required DateTime now,
  }) async {
    final moving = await (select(
      categoryBudgetLimits,
    )..where((l) => l.categoryId.equals(fromId) & l.deletedAt.isNull())).get();
    if (moving.isEmpty) return;

    for (final limit in moving) {
      final clash =
          await (select(categoryBudgetLimits)..where(
                (l) =>
                    l.budgetId.equals(limit.budgetId) &
                    l.categoryId.equals(toId) &
                    l.deletedAt.isNull(),
              ))
              .getSingleOrNull();

      if (clash == null) {
        await (update(
          categoryBudgetLimits,
        )..where((l) => l.id.equals(limit.id))).write(
          CategoryBudgetLimitsCompanion(
            categoryId: Value(toId),
            updatedAt: Value(now),
          ),
        );
        await customStatement(
          'UPDATE category_budget_limits SET '
          'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
          [limit.id],
        );
        continue;
      }

      // A percentage and a flat amount are not comparable, so the survivor's
      // own expression is kept rather than guessed between.
      final keepsBigger =
          clash.isPercent != limit.isPercent || clash.amount >= limit.amount;
      if (!keepsBigger) {
        await (update(
          categoryBudgetLimits,
        )..where((l) => l.id.equals(clash.id))).write(
          CategoryBudgetLimitsCompanion(
            amount: Value(limit.amount),
            updatedAt: Value(now),
          ),
        );
        await customStatement(
          'UPDATE category_budget_limits SET '
          'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
          [clash.id],
        );
      }

      await _retireCategoryLimit(limit, now);
    }
  }

  /// Remove a cap that lost a merge, saying so to the server only if it needs
  /// telling.
  Future<void> _retireCategoryLimit(
    CategoryBudgetLimit limit,
    DateTime now,
  ) async {
    if (limit.syncStatus == SyncStatus.pendingCreate) {
      // Never uploaded, so there is nothing to tombstone — and a tombstone
      // would push a delete for an id the server has never held.
      await (delete(
        categoryBudgetLimits,
      )..where((l) => l.id.equals(limit.id))).go();
      return;
    }

    await (update(
      categoryBudgetLimits,
    )..where((l) => l.id.equals(limit.id))).write(
      CategoryBudgetLimitsCompanion(
        deletedAt: Value(now),
        syncStatus: const Value(SyncStatus.pendingDelete),
        updatedAt: Value(now),
      ),
    );
  }

  // ============================================================
  // Wallet DAO methods
  // ============================================================
  /// Seed the default-account flag from the saved preference.
  ///
  /// The chosen account is kept in shared preferences, where the entry form can
  /// see it and a report cannot. Sharing a resolver between the two did not make
  /// them agree, because they could not be given the same inputs: with no
  /// account flagged, the form followed the preference and anything reading the
  /// database took the first account instead, so a figure meant one currency
  /// where it was typed and another where it was counted. Writing the
  /// preference onto the row settles it in the one field both sides read.
  ///
  /// **Only when no live account is flagged.** Seeding, not an opinion.
  /// Reasserting the preference on every read made it outrank the database,
  /// which is backwards in both directions that matter: choosing a different
  /// default in account management writes the flag and not the preference, so
  /// the next reload put the old one back; and another device's choice,
  /// arriving through a pull, was reverted the same way and pushed back as an
  /// edit. A stale preference could undo a settled decision indefinitely.
  ///
  /// Not a once-ever migration, despite how it was described: it runs again
  /// whenever nothing live holds the flag, which archiving or removing the
  /// default account brings about. That is deliberate — a still-live earlier
  /// choice is a better answer there than whichever account happens to be
  /// first — and it is why the preference is kept rather than retired.
  ///
  /// The condition is part of the write, not a decision taken before it. A
  /// read, a check in Dart and then a transaction protects the writes and not
  /// the reasoning that led to them: a choice established in between was still
  /// cleared and the older preference installed over it, which is the same
  /// regression the early return was added to stop, under a narrower race.
  ///
  /// The flag is synced, which is right: a user's default account is a choice,
  /// not a detail of this device.
  Future<void> reconcileDefaultWallet(String? preferredId) async {
    if (preferredId == null) return;

    // Only to establish that the preference names an account worth seeding.
    // Whether it is *needed*, and whether that account is still eligible when
    // the write happens, are both settled by the statement below.
    final wallets = await getAllWallets();
    if (!wallets.any((w) => w.id == preferredId && !w.isArchived)) return;

    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    await transaction(() async {
      // Flags the preference only while nothing live holds the flag, decided
      // and written in one statement. Zero rows means someone got there first,
      // and their answer is the newer one.
      //
      // Live means not archived *and* not deleted, on both sides. Moving this
      // decision out of Dart and into SQL lost the second half: the read it
      // replaced went through `getAllWallets`, which excludes tombstones, while
      // the statement did not. Deleting the default account leaves the row and
      // its flag in place for the deletion to be pushed, so that tombstone went
      // on satisfying the check and blocking the saved fallback — an ordinary
      // deletion, not a race. The same omission on the target let a row deleted
      // between the snapshot and the write be flagged as the default.
      final seeded = await customUpdate(
        'UPDATE wallets SET is_default = 1, '
        'sync_status = ${SyncStatus.markEditedSql}, updated_at = ? '
        'WHERE id = ? AND is_archived = 0 AND deleted_at IS NULL '
        'AND is_default = 0 '
        'AND NOT EXISTS ('
        '  SELECT 1 FROM wallets other '
        '  WHERE other.is_default = 1 AND other.is_archived = 0 '
        '    AND other.deleted_at IS NULL'
        ')',
        variables: [Variable<int>(now), Variable<String>(preferredId)],
        updates: {},
      );
      if (seeded == 0) return;

      // Nothing live could have held the flag, so this only tidies up an
      // archived account still carrying it.
      await customStatement(
        'UPDATE wallets SET is_default = 0, '
        'sync_status = ${SyncStatus.markEditedSql}, updated_at = ? '
        'WHERE is_default = 1 AND id <> ?',
        [now, preferredId],
      );
    });
  }

  /// Make [walletId] the default account, and no other.
  ///
  /// The single place the flag is written, so every path that lets a user pick
  /// a default leaves the same state behind — the previous arrangement had the
  /// settings screen and the accounts screen writing different things, which is
  /// how a preference and a flag came to disagree at all.
  Future<void> setDefaultWallet(String walletId) async {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    await transaction(() async {
      await customStatement(
        'UPDATE wallets SET is_default = 0, '
        'sync_status = ${SyncStatus.markEditedSql}, updated_at = ? '
        'WHERE is_default = 1 AND id <> ?',
        [now, walletId],
      );
      await customStatement(
        'UPDATE wallets SET is_default = 1, '
        'sync_status = ${SyncStatus.markEditedSql}, updated_at = ? '
        'WHERE id = ? AND is_default = 0',
        [now, walletId],
      );
    });
  }

  /// The currency totals are shown in.
  ///
  /// Resolved by the one shared rule, so a figure means the same thing wherever
  /// it is read. This used to have its own copy of the rule that skipped
  /// archived accounts, while the entry form's provider had another that did
  /// not — and merging an account archives it, so after merging the default
  /// account into one held in another currency the form asked for dollars while
  /// this said euros.
  Future<String> displayCurrency() async =>
      resolveDisplayCurrency(await getAllWallets());

  Future<List<Wallet>> getAllWallets() =>
      (select(wallets)
            ..where((w) => w.deletedAt.isNull())
            ..orderBy([
              (w) => OrderingTerm.asc(w.orderIndex),
              (w) => OrderingTerm.asc(w.createdAt),
            ]))
          .get();

  Future<Wallet?> findWalletById(String id) =>
      (select(wallets)..where((w) => w.id.equals(id))).getSingleOrNull();

  Future<int> addWallet(WalletsCompanion entry) => into(wallets).insert(entry);

  /// Persist a manual wallet ordering: each wallet's orderIndex becomes its
  /// position in [orderedIds]. Marks the rows pending so the order syncs.
  Future<void> updateWalletOrder(List<String> orderedIds) async {
    final now = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    for (var i = 0; i < orderedIds.length; i++) {
      // SyncStatus.markEditedSql rather than a hard-coded pendingUpdate: a
      // wallet the server has never seen must stay a create.
      await customStatement(
        'UPDATE wallets SET order_index = ?, updated_at = ?, '
        'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
        [i, now, orderedIds[i]],
      );
    }
  }

  Future<bool> updateWallet(WalletsCompanion entry) => _writeRow(
    update(wallets)..where((t) => t.id.equals(entry.id.value)),
    entry,
  );

  Future<int> deleteWallet(String id) =>
      (delete(wallets)..where((w) => w.id.equals(id))).go();

  /// Soft-delete a wallet (sets deletedAt + marks for sync) so the deletion propagates
  /// to the server instead of being a local-only hard delete.
  ///
  /// Budgets scoped to this wallet stop filtering on it. `walletIds` is not a
  /// foreign key, so nothing else would remove the reference, and a budget
  /// scoped only to a deleted wallet would otherwise match nothing at all.
  Future<void> softDeleteWallet(String id) async {
    await transaction(() async {
      await (update(wallets)..where((w) => w.id.equals(id))).write(
        WalletsCompanion(
          deletedAt: Value(DateTime.now()),
          syncStatus: const Value(SyncStatus.pendingDelete),
          updatedAt: Value(DateTime.now()),
        ),
      );
      await pruneWalletFromBudgets(id);
    });
  }

  /// Soft-delete every not-already-deleted transaction belonging to a wallet, marking them
  /// for sync. Called when a wallet is deleted so its transactions don't become orphans
  /// that keep skewing dashboard/report totals.
  Future<void> softDeleteTransactionsForWallet(String walletId) async {
    await (update(
      transactions,
    )..where((t) => t.walletId.equals(walletId) & t.deletedAt.isNull())).write(
      TransactionsCompanion(
        deletedAt: Value(DateTime.now()),
        syncStatus: const Value(SyncStatus.pendingDelete),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  /// FIXED: Was incorrectly filtering by balance.equals(0.0)
  Future<List<Wallet>> getDefaultWallets() =>
      (select(wallets)
            ..where((w) => w.isDefault.equals(true))
            ..where((w) => w.deletedAt.isNull()))
          .get();

  /// Update wallet balance (integer minor units / cents)
  Future<void> updateWalletBalance(String walletId, int newBalance) async {
    // Runs on EVERY transaction create, so hard-coding pendingUpdate here would
    // strand a brand-new device's wallet the moment its first transaction was
    // recorded — the wallet could then never be uploaded, and neither could any
    // transaction referencing it.
    await customStatement(
      'UPDATE wallets SET balance = ?, updated_at = ?, '
      'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
      [newBalance, DateTime.now().millisecondsSinceEpoch ~/ 1000, walletId],
    );
  }

  /// Persist a locally-derived wallet balance WITHOUT marking it for sync.
  ///
  /// Balance is client-authoritative: each device recomputes it from its opening
  /// balance + transactions. After a pull we recompute locally and store the
  /// result with this method so the derived value is never re-pushed — that would
  /// cause a cross-device last-write-wins balance ping-pong. `syncStatus` and
  /// `updatedAt` are intentionally left untouched.
  Future<void> setWalletBalanceLocal(String walletId, int newBalance) async {
    await (update(wallets)..where((w) => w.id.equals(walletId))).write(
      WalletsCompanion(balance: Value(newBalance)),
    );
  }

  // ============================================================
  // User Profile DAO methods
  // ============================================================
  Future<List<UserProfile>> getAllUserProfiles() => select(userProfiles).get();

  Future<UserProfile?> findUserProfileById(String userId) => (select(
    userProfiles,
  )..where((u) => u.userId.equals(userId))).getSingleOrNull();

  Future<int> addUserProfile(UserProfilesCompanion entry) =>
      into(userProfiles).insert(entry);

  Future<bool> updateUserProfile(UserProfilesCompanion entry) => _writeRow(
    update(userProfiles)..where((t) => t.userId.equals(entry.userId.value)),
    entry,
  );

  Future<int> deleteUserProfile(String userId) =>
      (delete(userProfiles)..where((u) => u.userId.equals(userId))).go();

  // ============================================================
  // Recurring Config DAO methods
  // ============================================================
  /// Every recurring config the user still has, excluding cancellation
  /// tombstones.
  ///
  /// Cancelling is a soft delete (`isActive = false` + `pendingDelete`) so the
  /// cancellation can be pushed to the server. Those rows must not show up in
  /// the subscriptions list — from the user's point of view they are gone.
  Future<List<RecurringConfig>> getAllRecurringConfigs() => (select(
    recurringConfigs,
  )..where((r) => r.syncStatus.equals(SyncStatus.pendingDelete).not())).get();

  /// Includes cancellation tombstones. Only the sync layer needs these.
  Future<List<RecurringConfig>> getAllRecurringConfigsIncludingTombstones() =>
      select(recurringConfigs).get();

  Future<RecurringConfig?> findRecurringConfigById(String id) => (select(
    recurringConfigs,
  )..where((r) => r.id.equals(id))).getSingleOrNull();

  Future<int> addRecurringConfig(RecurringConfigsCompanion entry) =>
      into(recurringConfigs).insert(entry);

  Future<bool> updateRecurringConfig(RecurringConfigsCompanion entry) =>
      _writeRow(
        update(recurringConfigs)..where((t) => t.id.equals(entry.id.value)),
        entry,
      );

  Future<int> deleteRecurringConfig(String id) =>
      (delete(recurringConfigs)..where((r) => r.id.equals(id))).go();

  /// Get active recurring configs
  Future<List<RecurringConfig>> getActiveRecurringConfigs() =>
      (select(recurringConfigs)..where((r) => r.isActive.equals(true))).get();

  /// Get recurring configs due for processing
  Future<List<RecurringConfig>> getDueRecurringConfigs() =>
      (select(recurringConfigs)
            ..where((r) => r.isActive.equals(true))
            ..where(
              (r) => r.nextOccurrence.isSmallerOrEqualValue(DateTime.now()),
            ))
          .get();

  /// Update next occurrence after processing
  Future<void> updateNextOccurrence(
    String id,
    DateTime nextOccurrence,
    bool isActive,
  ) async {
    await customStatement(
      'UPDATE recurring_configs SET next_occurrence = ?, is_active = ?, '
      'updated_at = ?, sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
      [
        nextOccurrence.millisecondsSinceEpoch ~/ 1000,
        isActive ? 1 : 0,
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        id,
      ],
    );
  }

  // ============================================================
  // Objective DAO methods
  // ============================================================
  Future<List<Objective>> getAllObjectives() =>
      (select(objectives)..where((o) => o.deletedAt.isNull())).get();

  Future<Objective?> findObjectiveById(String id) =>
      (select(objectives)..where((o) => o.id.equals(id))).getSingleOrNull();

  Future<int> addObjective(ObjectivesCompanion entry) =>
      into(objectives).insert(entry);

  Future<bool> updateObjective(ObjectivesCompanion entry) => _writeRow(
    update(objectives)..where((t) => t.id.equals(entry.id.value)),
    entry,
  );

  Future<int> deleteObjective(String id) =>
      (delete(objectives)..where((o) => o.id.equals(id))).go();

  /// Get active (non-archived) objectives
  Future<List<Objective>> getActiveObjectives() =>
      (select(objectives)
            ..where((o) => o.isArchived.equals(false))
            ..where((o) => o.deletedAt.isNull()))
          .get();

  /// Get pinned objectives
  Future<List<Objective>> getPinnedObjectives() =>
      (select(objectives)
            ..where((o) => o.isPinned.equals(true))
            ..where((o) => o.deletedAt.isNull()))
          .get();

  /// Get goals (saving type objectives)
  Future<List<Objective>> getGoals() =>
      (select(objectives)
            ..where((o) => o.type.equals('goal'))
            ..where((o) => o.deletedAt.isNull()))
          .get();

  /// Get loans (debt type objectives)
  Future<List<Objective>> getLoans() =>
      (select(objectives)
            ..where((o) => o.type.equals('loan'))
            ..where((o) => o.deletedAt.isNull()))
          .get();

  // ============================================================
  // Objective Transaction DAO methods
  // ============================================================
  Future<List<ObjectiveTransaction>> getObjectiveTransactions(
    String objectiveId,
  ) => (select(
    objectiveTransactions,
  )..where((ot) => ot.objectiveId.equals(objectiveId))).get();

  Future<int> addObjectiveTransaction(ObjectiveTransactionsCompanion entry) =>
      into(objectiveTransactions).insert(entry);

  Future<int> removeObjectiveTransaction(
    String objectiveId,
    String transactionId,
  ) =>
      (delete(objectiveTransactions)..where(
            (ot) =>
                ot.objectiveId.equals(objectiveId) &
                ot.transactionId.equals(transactionId),
          ))
          .go();

  /// Transactions assigned to an objective.
  ///
  /// The assignment lives in `transactions.objective_id`, which is part of the
  /// sync contract and therefore travels between devices. The
  /// `objective_transactions` junction table is legacy: it was never
  /// synchronized, so progress recorded through it existed on one device only
  /// and disappeared on a reinstall. Schema 12 backfilled its rows onto this
  /// column, and nothing writes to it any more.
  Future<List<Transaction>> getTransactionsForObjective(String objectiveId) =>
      (select(transactions)
            ..where((t) => t.objectiveId.equals(objectiveId))
            ..where((t) => t.deletedAt.isNull())
            ..orderBy([(t) => OrderingTerm.desc(t.date)]))
          .get();

  /// What has actually been put toward an objective, in cents.
  ///
  /// Only transactions whose money has moved count, via
  /// [TransactionPolicy.countsTowardObjective]. This used to sum every linked
  /// row, so an unpaid bill scheduled for next month already counted as
  /// progress and a goal could report itself complete on money that had not
  /// left anyone's account. It was the last money surface in the app not going
  /// through the shared policy.
  ///
  /// What counts as progress depends on the kind of objective; see
  /// [TransactionPolicy.objectiveContribution].
  Future<int> getObjectiveProgress(String objectiveId) async {
    final objective = await findObjectiveById(objectiveId);
    final isLoan = objective?.type == ObjectiveType.loan.name;
    final linked = await getTransactionsForObjective(objectiveId);
    return linked.fold<int>(
      0,
      (sum, t) =>
          sum + TransactionPolicy.objectiveContribution(t, isLoan: isLoan),
    );
  }

  /// Assign [transactionId] to [objectiveId], marking the row for sync so the
  /// link reaches other devices.
  Future<void> linkTransactionToObjective(
    String objectiveId,
    String transactionId,
  ) async {
    await customStatement(
      'UPDATE transactions SET objective_id = ?, updated_at = ?, '
      'sync_status = ${SyncStatus.markEditedSql} WHERE id = ?',
      [
        objectiveId,
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        transactionId,
      ],
    );
  }

  /// Remove [transactionId]'s objective assignment (sync-aware).
  Future<void> unlinkTransactionFromObjective(
    String objectiveId,
    String transactionId,
  ) async {
    await customStatement(
      'UPDATE transactions SET objective_id = NULL, updated_at = ?, '
      'sync_status = ${SyncStatus.markEditedSql} '
      'WHERE id = ? AND objective_id = ?',
      [
        DateTime.now().millisecondsSinceEpoch ~/ 1000,
        transactionId,
        objectiveId,
      ],
    );
  }

  /// Detach every transaction from [objectiveId] (used when it is deleted).
  Future<void> unlinkAllTransactionsFromObjective(String objectiveId) async {
    await customStatement(
      'UPDATE transactions SET objective_id = NULL, updated_at = ?, '
      'sync_status = ${SyncStatus.markEditedSql} WHERE objective_id = ?',
      [DateTime.now().millisecondsSinceEpoch ~/ 1000, objectiveId],
    );
  }

  // ============================================================
  // Associated Title DAO methods (Smart Categorization)
  // ============================================================
  /// [categoryId] together with any categories filed inside it.
  ///
  /// A budget names one category, but the money it is meant to limit can be
  /// recorded against a category the user put inside that one. Anything asking
  /// "how much has gone on this area" has to look at the family, not the label.
  ///
  /// One level deep, because that is as deep as a category can go here.
  Future<Set<String>> categoryFamilyIds(String categoryId) async {
    if (categoryId.isEmpty) return const {};

    final children =
        await (select(categories)..where(
              (c) => c.mainCategoryId.equals(categoryId) & c.deletedAt.isNull(),
            ))
            .get();

    return {categoryId, ...children.map((c) => c.id)};
  }

  /// Past titles matching [query], most-used first, with the category each was
  /// last filed under.
  ///
  /// Searched in the database rather than over a cached list, because the point
  /// of the feature is to reach something typed months ago. Holding the last
  /// twenty titles in memory and filtering those would answer for the handful a
  /// user repeats constantly and silently fail for everything else — which is
  /// the same as not having it, only harder to notice.
  ///
  /// Transfers and transfer fees are excluded: both are titled by the app, and
  /// offering "Transfer" would file an ordinary purchase under the category the
  /// app keeps for its own bookkeeping.
  Future<List<TitleUsage>> searchTitleUsages(
    String query, {
    int limit = 8,
  }) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return const [];

    // LIKE treats these as wildcards, so a user typing one would otherwise get
    // matches they did not ask for.
    final escaped = trimmed
        .toLowerCase()
        .replaceAll('\\', '\\\\')
        .replaceAll('%', '\\%')
        .replaceAll('_', '\\_');

    final rows = await customSelect(
      r'''
      SELECT t.title AS title,
             COUNT(*) AS use_count,
             MAX(t.date) AS last_used,
             (SELECT t2.category_id
                FROM transactions t2
               WHERE LOWER(t2.title) = LOWER(t.title)
                 AND t2.deleted_at IS NULL
                 AND t2.category_id IS NOT NULL
               ORDER BY t2.date DESC
               LIMIT 1) AS category_id
        FROM transactions t
       WHERE t.deleted_at IS NULL
         AND TRIM(t.title) <> ''
         AND t.transaction_type NOT IN (?, ?)
         AND t.fee_for_transaction_id IS NULL
         AND LOWER(t.title) LIKE ? ESCAPE '\'
       GROUP BY LOWER(t.title)
       ORDER BY use_count DESC, last_used DESC
       LIMIT ?
      ''',
      variables: [
        Variable<String>(TransactionPolicy.transferType),
        Variable<String>(TransactionPolicy.adjustmentType),
        Variable<String>('%$escaped%'),
        Variable<int>(limit),
      ],
      readsFrom: {transactions},
    ).get();

    return rows
        .map(
          (row) => TitleUsage(
            title: row.read<String>('title'),
            useCount: row.read<int>('use_count'),
            categoryId: row.readNullable<String>('category_id'),
          ),
        )
        .toList();
  }

  /// The category a naming rule gives [title], or null when none applies.
  ///
  /// Rules were stored, edited, listed and synced, and nothing ever read one.
  /// The form suggested categories from transaction history alone, so a rule
  /// the user wrote could not change anything the app did — which is the whole
  /// of what a rule is for.
  ///
  /// An exact rule wins over a containing one, and a longer containing match
  /// wins over a shorter: "Tesco Petrol" is more specific than "Tesco", and the
  /// more specific statement of intent is the one the user meant.
  Future<String?> categoryForTitle(String title) async {
    final normalized = title.trim().toLowerCase();
    if (normalized.isEmpty) return null;

    // A rule filing into an archived category is set aside rather than
    // obeyed: the user has said not to file there any more, and a broader
    // rule may still have a live answer.
    final archived = {
      for (final c in await (select(
        categories,
      )..where((c) => c.isArchived.equals(true))).get())
        c.id,
    };
    final rules = (await getAllAssociatedTitles())
        .where((rule) => !archived.contains(rule.categoryId))
        .toList();

    for (final rule in rules) {
      if (rule.title.trim().toLowerCase() == normalized) return rule.categoryId;
    }

    AssociatedTitle? best;
    for (final rule in rules) {
      if (rule.isExactMatch) continue;
      final needle = rule.title.trim().toLowerCase();
      if (needle.isEmpty || !normalized.contains(needle)) continue;
      if (best == null || needle.length > best.title.trim().length) {
        best = rule;
      }
    }
    return best?.categoryId;
  }

  Future<List<AssociatedTitle>> getAllAssociatedTitles() =>
      (select(associatedTitles)..where((a) => a.deletedAt.isNull())).get();

  Future<AssociatedTitle?> findAssociatedTitleById(String id) => (select(
    associatedTitles,
  )..where((a) => a.id.equals(id))).getSingleOrNull();

  Future<int> addAssociatedTitle(AssociatedTitlesCompanion entry) =>
      into(associatedTitles).insert(entry);

  Future<bool> updateAssociatedTitle(AssociatedTitlesCompanion entry) =>
      _writeRow(
        update(associatedTitles)..where((t) => t.id.equals(entry.id.value)),
        entry,
      );

  /// Tombstone a rule so the deletion reaches the other devices.
  Future<void> deleteAssociatedTitle(String id) async {
    await (update(associatedTitles)..where((a) => a.id.equals(id))).write(
      AssociatedTitlesCompanion(
        deletedAt: Value(DateTime.now()),
        updatedAt: Value(DateTime.now()),
        syncStatus: const Value(SyncStatus.pendingDelete),
      ),
    );
  }

  /// Add or update the rule for [title], marking it for sync.
  ///
  /// Upserts on the title rather than the id, because the title is what the
  /// user is choosing: teaching the app about Tesco twice is a correction, not
  /// a second rule that contradicts the first.
  ///
  /// [id] names a rule being *edited*, and takes precedence over that lookup.
  /// Without it, changing a rule's title matched nothing and wrote a second
  /// rule — leaving the old one in place, contradicting the new one, and
  /// looking to the user as though the edit had simply not saved.
  Future<void> setAssociatedTitle({
    required String title,
    required String categoryId,
    bool isExactMatch = false,
    String? id,
  }) async {
    final normalized = title.trim();
    if (normalized.isEmpty) return;

    final existing = id != null
        ? await findAssociatedTitleById(id)
        : await (select(associatedTitles)..where(
                (a) =>
                    a.title.lower().equals(normalized.toLowerCase()) &
                    a.deletedAt.isNull(),
              ))
              .getSingleOrNull();

    if (existing == null) {
      await into(associatedTitles).insert(
        AssociatedTitlesCompanion.insert(
          id: const Uuid().v4(),
          title: normalized,
          categoryId: categoryId,
          isExactMatch: Value(isExactMatch),
          syncStatus: const Value(SyncStatus.pendingCreate),
        ),
      );
      return;
    }

    await (update(
      associatedTitles,
    )..where((a) => a.id.equals(existing.id))).write(
      AssociatedTitlesCompanion(
        title: Value(normalized),
        categoryId: Value(categoryId),
        isExactMatch: Value(isExactMatch),
        updatedAt: Value(DateTime.now()),
        syncStatus: Value(SyncStatus.markEdited(existing.syncStatus)),
      ),
    );
  }

  /// Find category suggestion by exact title match
  Future<AssociatedTitle?> findExactTitleMatch(String title) =>
      (select(associatedTitles)
            ..where((a) => a.title.equals(title.toLowerCase()))
            ..where((a) => a.isExactMatch.equals(true))
            ..where((a) => a.deletedAt.isNull()))
          .getSingleOrNull();

  /// Find category suggestion by contains match
  Future<List<AssociatedTitle>> findContainsTitleMatches() =>
      (select(associatedTitles)
            ..where((a) => a.isExactMatch.equals(false))
            ..where((a) => a.deletedAt.isNull()))
          .get();

  /// Get associated titles for a category
  Future<List<AssociatedTitle>> getAssociatedTitlesForCategory(
    String categoryId,
  ) =>
      (select(associatedTitles)
            ..where((a) => a.categoryId.equals(categoryId))
            ..where((a) => a.deletedAt.isNull()))
          .get();

  // ============================================================
  // Sync State DAO methods
  // ============================================================
  Future<List<SyncState>> getAllSyncStates() => select(syncStates).get();

  Future<SyncState?> getSyncStateForTable(String tableName) => (select(
    syncStates,
  )..where((s) => s.syncTableName.equals(tableName))).getSingleOrNull();

  Future<int> addSyncState(SyncStatesCompanion entry) =>
      into(syncStates).insert(entry);

  Future<void> updateSyncState(String tableName, int serverVersion) async {
    final existing = await getSyncStateForTable(tableName);
    if (existing != null) {
      await (update(
        syncStates,
      )..where((s) => s.syncTableName.equals(tableName))).write(
        SyncStatesCompanion(
          lastServerVersion: Value(serverVersion),
          lastSyncAt: Value(DateTime.now()),
          updatedAt: Value(DateTime.now()),
        ),
      );
    } else {
      await addSyncState(
        SyncStatesCompanion(
          syncTableName: Value(tableName),
          lastServerVersion: Value(serverVersion),
          lastSyncAt: Value(DateTime.now()),
        ),
      );
    }
  }

  /// Mark all records in a table as synced
  Future<void> markTableAsSynced(String tableName) async {
    // Update sync status based on table name
    switch (tableName) {
      case 'categories':
        await (update(categories)
              ..where((c) => c.syncStatus.isBiggerThanValue(0)))
            .write(const CategoriesCompanion(syncStatus: Value(0)));
        break;
      case 'wallets':
        await (update(wallets)..where((w) => w.syncStatus.isBiggerThanValue(0)))
            .write(const WalletsCompanion(syncStatus: Value(0)));
        break;
      case 'transactions':
        await (update(transactions)
              ..where((t) => t.syncStatus.isBiggerThanValue(0)))
            .write(const TransactionsCompanion(syncStatus: Value(0)));
        break;
      case 'budgets':
        await (update(budgets)..where((b) => b.syncStatus.isBiggerThanValue(0)))
            .write(const BudgetsCompanion(syncStatus: Value(0)));
        break;
      case 'payment_methods':
        await (update(paymentMethods)
              ..where((p) => p.syncStatus.isBiggerThanValue(0)))
            .write(const PaymentMethodsCompanion(syncStatus: Value(0)));
        break;
      case 'recurring_configs':
        await (update(recurringConfigs)
              ..where((r) => r.syncStatus.isBiggerThanValue(0)))
            .write(const RecurringConfigsCompanion(syncStatus: Value(0)));
        break;
      case 'objectives':
        await (update(objectives)
              ..where((o) => o.syncStatus.isBiggerThanValue(0)))
            .write(const ObjectivesCompanion(syncStatus: Value(0)));
        break;
      case 'plans':
        await (update(plans)..where((p) => p.syncStatus.isBiggerThanValue(0)))
            .write(const PlansCompanion(syncStatus: Value(0)));
        break;
      case 'investments':
        await (update(investments)
              ..where((i) => i.syncStatus.isBiggerThanValue(0)))
            .write(const InvestmentsCompanion(syncStatus: Value(0)));
        break;
      case 'associated_titles':
        await (update(associatedTitles)
              ..where((a) => a.syncStatus.isBiggerThanValue(0)))
            .write(const AssociatedTitlesCompanion(syncStatus: Value(0)));
        break;
      case 'exchange_rates':
        await (update(exchangeRates)
              ..where((e) => e.syncStatus.isBiggerThanValue(0)))
            .write(const ExchangeRatesCompanion(syncStatus: Value(0)));
        break;
    }
  }

  // ============================================================
  // Exchange Rate DAO methods
  // ============================================================
  Future<List<ExchangeRate>> getAllExchangeRates() =>
      select(exchangeRates).get();

  Future<ExchangeRate?> findExchangeRateById(String id) =>
      (select(exchangeRates)..where((e) => e.id.equals(id))).getSingleOrNull();

  /// Get exchange rate for a specific currency pair
  Future<ExchangeRate?> getExchangeRate(
    String fromCurrency,
    String toCurrency,
  ) =>
      (select(exchangeRates)
            ..where((e) => e.fromCurrency.equals(fromCurrency.toUpperCase()))
            ..where((e) => e.toCurrency.equals(toCurrency.toUpperCase())))
          .getSingleOrNull();

  Future<int> addExchangeRate(ExchangeRatesCompanion entry) =>
      into(exchangeRates).insert(entry);

  Future<bool> updateExchangeRate(ExchangeRatesCompanion entry) => _writeRow(
    update(exchangeRates)..where((t) => t.id.equals(entry.id.value)),
    entry,
  );

  Future<int> deleteExchangeRate(String id) =>
      (delete(exchangeRates)..where((e) => e.id.equals(id))).go();

  /// Upsert exchange rate (insert or update if exists)
  Future<void> upsertExchangeRate({
    required String fromCurrency,
    required String toCurrency,
    double? apiRate,
    double? customRate,
    bool? useCustomRate,
    DateTime? apiRateFetchedAt,
  }) async {
    final existing = await getExchangeRate(fromCurrency, toCurrency);
    final now = DateTime.now();

    if (existing != null) {
      // Update existing
      await (update(
        exchangeRates,
      )..where((e) => e.id.equals(existing.id))).write(
        ExchangeRatesCompanion(
          apiRate: apiRate != null ? Value(apiRate) : const Value.absent(),
          customRate: customRate != null
              ? Value(customRate)
              : const Value.absent(),
          useCustomRate: useCustomRate != null
              ? Value(useCustomRate)
              : const Value.absent(),
          apiRateFetchedAt: apiRateFetchedAt != null
              ? Value(apiRateFetchedAt)
              : const Value.absent(),
          updatedAt: Value(now),
          syncStatus: const Value(SyncStatus.pendingUpdate),
        ),
      );
    } else {
      // Insert new.
      //
      // A UUID, not a timestamp. The id used to be the current millisecond, and
      // storing a downloaded rate table writes one row per currency in a tight
      // loop — so two of them landing in the same millisecond collided on the
      // primary key and the refresh threw partway through, leaving some
      // currencies stored and the rest not.
      final id = const Uuid().v4();
      await into(exchangeRates).insert(
        ExchangeRatesCompanion(
          id: Value(id),
          fromCurrency: Value(fromCurrency.toUpperCase()),
          toCurrency: Value(toCurrency.toUpperCase()),
          apiRate: Value(apiRate),
          customRate: Value(customRate),
          useCustomRate: Value(useCustomRate ?? false),
          apiRateFetchedAt: Value(apiRateFetchedAt),
          createdAt: Value(now),
          updatedAt: Value(now),
          syncStatus: const Value(SyncStatus.pendingCreate),
        ),
      );
    }
  }

  /// Get all exchange rates with custom overrides
  Future<List<ExchangeRate>> getCustomExchangeRates() =>
      (select(exchangeRates)..where((e) => e.useCustomRate.equals(true))).get();

  /// Get exchange rates that need to be synced
  Future<List<ExchangeRate>> getPendingSyncExchangeRates() => (select(
    exchangeRates,
  )..where((e) => e.syncStatus.isBiggerThanValue(0))).get();

  /// Clear custom rate and use API rate
  Future<void> clearCustomRate(String fromCurrency, String toCurrency) async {
    final existing = await getExchangeRate(fromCurrency, toCurrency);
    if (existing != null) {
      await (update(
        exchangeRates,
      )..where((e) => e.id.equals(existing.id))).write(
        ExchangeRatesCompanion(
          customRate: const Value(null),
          useCustomRate: const Value(false),
          updatedAt: Value(DateTime.now()),
          syncStatus: const Value(SyncStatus.pendingUpdate),
        ),
      );
    }
  }

  /// Set a custom rate override
  Future<void> setCustomRate(
    String fromCurrency,
    String toCurrency,
    double rate,
  ) async {
    await upsertExchangeRate(
      fromCurrency: fromCurrency,
      toCurrency: toCurrency,
      customRate: rate,
      useCustomRate: true,
    );
  }

  // ============================================================
  // Global Sync Timestamp Methods
  // ============================================================

  /// Get the persisted last-sync timestamp (stored as a '_global' row in SyncStates)
  Future<DateTime?> getLastSyncTimestamp() async {
    final row = await (select(
      syncStates,
    )..where((s) => s.syncTableName.equals('_global'))).getSingleOrNull();
    return row?.lastSyncAt;
  }

  /// Upsert the global last-sync timestamp
  Future<void> setLastSyncTimestamp(DateTime timestamp) async {
    final existing = await (select(
      syncStates,
    )..where((s) => s.syncTableName.equals('_global'))).getSingleOrNull();

    if (existing != null) {
      await (update(
        syncStates,
      )..where((s) => s.syncTableName.equals('_global'))).write(
        SyncStatesCompanion(
          lastSyncAt: Value(timestamp),
          updatedAt: Value(DateTime.now()),
        ),
      );
    } else {
      await into(syncStates).insert(
        SyncStatesCompanion(
          syncTableName: const Value('_global'),
          lastSyncAt: Value(timestamp),
        ),
      );
    }
  }

  /// Forget where the pull cursor had reached.
  ///
  /// After a restore from a file the rows on this device are no longer the ones
  /// the cursor was describing, so asking the server for "changes since then"
  /// would skip everything it already held. Clearing it makes the next sync a
  /// full pull, which is the only honest way to reconcile.
  Future<void> clearLastSyncTimestamp() async {
    await (delete(
      syncStates,
    )..where((s) => s.syncTableName.equals('_global'))).go();
  }

  // ============================================================
  // Data Management Methods
  // ============================================================

  /// Clear all user data (transactions, categories, wallets, budgets, etc.)
  /// and reset settings to defaults. Used for "Clear All Data" in settings.
  ///
  /// [reseedSystemCategories] must be false when the caller is about to apply a
  /// cloud snapshot: re-creating the system categories here would give them
  /// fresh local ids that then collide, on the unique `default_key` index, with
  /// the account's own copies arriving from the server — aborting the restore.
  /// Restore calls [ensureSystemCategoriesExist] afterwards instead, which fills
  /// only genuine gaps.
  Future<void> clearAllData({bool reseedSystemCategories = true}) async {
    // Delete all transactions first (foreign key references)
    await delete(transactions).go();

    // Delete objective transactions (junction table)
    await delete(objectiveTransactions).go();

    // Delete objectives
    await delete(objectives).go();

    // Delete per-category budget caps before the budgets they hang off.
    await delete(categoryBudgetLimits).go();

    // Delete budgets
    await delete(budgets).go();

    // Delete recurring configs
    await delete(recurringConfigs).go();

    // Delete associated titles (smart categorization)
    await delete(associatedTitles).go();

    // Delete all categories (including system categories)
    await delete(categories).go();

    // Delete all wallets
    await delete(wallets).go();

    // Delete all payment methods
    await delete(paymentMethods).go();

    // Delete exchange rates
    await delete(exchangeRates).go();

    // Clear sync states
    await delete(syncStates).go();

    // Reset settings to defaults
    await delete(settings).go();
    await insertSettings(SettingsCompanion.insert());

    // Recreate system categories
    if (reseedSystemCategories) {
      await ensureSystemCategoriesExist();
    }
  }

  /// Clear app cache (sync states only, preserves user data)
  /// Used for "Clear Cache" in settings.
  Future<void> clearCache() async {
    // Clear sync states (forces re-sync)
    await delete(syncStates).go();

    // Reset all sync statuses to pending
    await customStatement('''
      UPDATE transactions SET sync_status = 1 WHERE sync_status = 0
    ''');
    await customStatement('''
      UPDATE categories SET sync_status = 1 WHERE sync_status = 0
    ''');
    await customStatement('''
      UPDATE wallets SET sync_status = 1 WHERE sync_status = 0
    ''');
    await customStatement('''
      UPDATE budgets SET sync_status = 1 WHERE sync_status = 0
    ''');
    await customStatement('''
      UPDATE objectives SET sync_status = 1 WHERE sync_status = 0
    ''');
    await customStatement('''
      UPDATE payment_methods SET sync_status = 1 WHERE sync_status = 0
    ''');
    await customStatement('''
      UPDATE recurring_configs SET sync_status = 1 WHERE sync_status = 0
    ''');
    await customStatement('''
      UPDATE associated_titles SET sync_status = 1 WHERE sync_status = 0
    ''');
    // NOTE: exchange_rates is intentionally NOT reset here. It carries a
    // syncStatus column for historical reasons but is DEVICE-LOCAL: SyncService
    // has no cloud operation for it, so flagging it pending would only produce
    // rows that could never drain. See [deviceLocalTables].
  }

  /// Tables that carry a `syncStatus` column but are deliberately device-local.
  ///
  /// Neither the client nor the backend has a sync operation for these, so their
  /// contents stay on the device that created them:
  ///
  /// * `exchange_rates` — custom FX overrides, meaningful only alongside the
  ///   locally cached API rates they override.
  /// Listed explicitly so the vestigial column is not mistaken for a promise
  /// that this data follows the user across premium devices.
  ///
  /// `associated_titles` used to be here. Title rules are something the user
  /// teaches the app deliberately, so losing them on a reinstall was a real
  /// loss rather than a cache miss; they sync now.
  static const List<String> deviceLocalTables = ['exchange_rates'];

  /// Get database statistics for display in settings
  Future<Map<String, int>> getDatabaseStats() async {
    final transactionCount = await (select(
      transactions,
    )..where((t) => t.deletedAt.isNull())).get().then((list) => list.length);

    final categoryCount = await (select(
      categories,
    )..where((c) => c.deletedAt.isNull())).get().then((list) => list.length);

    final walletCount = await (select(
      wallets,
    )..where((w) => w.deletedAt.isNull())).get().then((list) => list.length);

    final budgetCount = await (select(
      budgets,
    )..where((b) => b.deletedAt.isNull())).get().then((list) => list.length);

    final objectiveCount = await (select(
      objectives,
    )..where((o) => o.deletedAt.isNull())).get().then((list) => list.length);

    return {
      'transactions': transactionCount,
      'categories': categoryCount,
      'wallets': walletCount,
      'budgets': budgetCount,
      'objectives': objectiveCount,
    };
  }
}
