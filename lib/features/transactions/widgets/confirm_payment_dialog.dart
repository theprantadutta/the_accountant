import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/core/services/currency_service.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart'
    show Transaction, Wallet;
import 'package:the_accountant/features/transactions/services/foreign_amount_service.dart';
import 'package:the_accountant/features/transactions/widgets/foreign_amount_sheet.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';

/// What was really charged (or received) when a waiting payment was confirmed.
class ConfirmedPayment {
  const ConfirmedPayment({required this.amount, this.foreign});

  /// In the account's minor units.
  final int amount;

  /// What it was in another currency, or null when it was not in one.
  final ForeignAmount? foreign;
}

/// Asks what a waiting payment really came to, and what it was in another
/// currency.
///
/// Both are filled in with what is expected, so a payment that matched is one
/// tap. A salary or a server bill in dollars comes to a different amount every
/// month, so this is where that month's figure and its dollars are recorded.
Future<ConfirmedPayment?> showConfirmPaymentDialog(
  BuildContext context, {
  required Transaction transaction,
  required List<Wallet> wallets,
  ForeignAmount? initialForeign,
}) {
  return showDialog<ConfirmedPayment>(
    context: context,
    builder: (_) => _ConfirmPaymentDialog(
      transaction: transaction,
      wallets: wallets,
      initialForeign: initialForeign,
    ),
  );
}

class _ConfirmPaymentDialog extends StatefulWidget {
  const _ConfirmPaymentDialog({
    required this.transaction,
    required this.wallets,
    this.initialForeign,
  });

  final Transaction transaction;
  final List<Wallet> wallets;
  final ForeignAmount? initialForeign;

  @override
  State<_ConfirmPaymentDialog> createState() => _ConfirmPaymentDialogState();
}

class _ConfirmPaymentDialogState extends State<_ConfirmPaymentDialog> {
  late final TextEditingController _amount = TextEditingController(
    text: (widget.transaction.amount / 100).toStringAsFixed(2),
  );
  late ForeignAmount? _foreign = widget.initialForeign;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Wallet? get _wallet => widget.wallets
      .where((w) => w.id == widget.transaction.walletId)
      .firstOrNull;

  void _confirm() {
    final value = double.tryParse(_amount.text.trim().replaceAll(',', ''));
    if (value == null || value <= 0) return;
    Navigator.of(
      context,
    ).pop(ConfirmedPayment(amount: (value * 100).round(), foreign: _foreign));
  }

  Future<void> _editForeign(Wallet wallet) async {
    final choice = await showForeignAmountSheet(
      context,
      walletId: wallet.id,
      walletCurrency: wallet.currency,
      wallets: widget.wallets,
      initial: _foreign,
    );
    if (choice != null && mounted) setState(() => _foreign = choice.value);
  }

  String _foreignSummary(ForeignAmount foreign) {
    final amount =
        '${CurrencyInfo.getSymbol(foreign.currency)}'
        '${(foreign.amount / 100).toStringAsFixed(2)}';
    if (foreign.fee <= 0) return amount;
    final feeWallet = widget.wallets
        .where((w) => w.id == (foreign.feeWalletId ?? _wallet?.id))
        .firstOrNull;
    final fee =
        '${CurrencyInfo.getSymbol(feeWallet?.currency ?? '')}'
        '${(foreign.fee / 100).toStringAsFixed(2)}';
    return '$amount · ${L10n.of(context).txnFeeLine(fee)}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context);
    final wallet = _wallet;
    final foreign = _foreign;
    return AlertDialog(
      title: Text(l10n.txConfirmPayment),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            key: const Key('confirm_amount'),
            controller: _amount,
            autofocus: true,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: widget.transaction.isIncome
                  ? l10n.txnAmountReceived
                  : l10n.txAmountCharged,
              prefixText: wallet == null
                  ? null
                  : '${CurrencyInfo.getSymbol(wallet.currency)} ',
            ),
            onSubmitted: (_) => _confirm(),
          ),
          if (wallet != null) ...[
            const SizedBox(height: 12),
            ListTile(
              key: const Key('confirm_foreign'),
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.currency_exchange),
              title: Text(l10n.addForeign),
              subtitle: Text(
                foreign == null
                    ? l10n.addForeignHint
                    : _foreignSummary(foreign),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _editForeign(wallet),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.actionCancel),
        ),
        FilledButton(onPressed: _confirm, child: Text(l10n.actionConfirm)),
      ],
    );
  }
}
