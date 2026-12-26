import 'package:the_accountant/l10n/app_l10n.dart';
import 'package:the_accountant/core/services/analytics_service.dart';
import 'dart:io';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart' show SharePlus, ShareParams, XFile;
import 'package:the_accountant/core/themes/app_colors.dart';
import 'package:the_accountant/core/themes/app_spacing.dart';
import 'package:the_accountant/core/utils/date_formatter.dart';
import 'package:the_accountant/core/services/currency_service.dart';
import 'package:the_accountant/data/datasources/local/app_database.dart';
import 'package:the_accountant/data/datasources/local/database_provider.dart';
import 'package:the_accountant/features/premium/providers/premium_provider.dart';
import 'package:the_accountant/features/settings/providers/settings_provider.dart';
import 'package:the_accountant/features/settings/services/pdf_export_service.dart';
import 'package:the_accountant/features/ads/reward_flow.dart';
import 'package:the_accountant/features/ads/rewarded_ads.dart';
import 'package:the_accountant/features/ai_assistant/providers/ai_quota_provider.dart';
import 'package:the_accountant/core/providers/currency_provider.dart';

class ExportScreen extends ConsumerStatefulWidget {
  const ExportScreen({super.key});

  @override
  ConsumerState<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends ConsumerState<ExportScreen> {
  DateTimeRange? _selectedDateRange;
  String _selectedFormat = 'csv';
  bool _isExporting = false;
  bool _includeCategories = true;
  bool _includeWallets = true;

  @override
  void initState() {
    super.initState();
    // Default to current month
    final now = DateTime.now();
    _selectedDateRange = DateTimeRange(
      start: DateTime(now.year, now.month, 1),
      end: now,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isPremium = ref.watch(premiumProvider).isPremium;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(L10n.of(context).settingsExportData),
      ),
      body: CappedBody(
        child: ListView(
          padding: EdgeInsets.all(AppSpacing.md),
          children: [
            // Export info
            _buildInfoCard(),
            SizedBox(height: AppSpacing.lg),

            // Date range selection
            _buildSectionHeader(
              L10n.of(context).settingsExportSectionDateRange,
            ),
            _buildSettingsCard([_buildDateRangeTile()]),
            SizedBox(height: AppSpacing.md),

            // Quick date options
            _buildQuickDateOptions(),
            SizedBox(height: AppSpacing.lg),

            // Export format
            _buildSectionHeader(L10n.of(context).settingsExportSectionFormat),
            _buildSettingsCard([
              _buildFormatTile(
                icon: Icons.table_chart_outlined,
                title: L10n.of(context).settingsCsv,
                subtitle: L10n.of(
                  context,
                ).settingsSpreadsheetFormatForExcelGoogle,
                value: 'csv',
              ),
              _buildDivider(),
              _buildFormatTile(
                icon: Icons.picture_as_pdf_outlined,
                title: L10n.of(context).settingsPdfReport,
                subtitle: L10n.of(
                  context,
                ).settingsFormattedSummaryWithBreakdowns,
                value: 'pdf',
                // Selectable for everyone: free users export by watching an ad.
                locked: false,
                badge: !isPremium,
              ),
            ]),
            SizedBox(height: AppSpacing.lg),

            // Export options
            _buildSectionHeader(L10n.of(context).settingsExportSectionInclude),
            _buildSettingsCard([
              _buildCheckboxTile(
                title: L10n.of(context).navTransactions,
                subtitle: L10n.of(context).settingsAllIncomeAndExpenseRecords,
                checked: true,
                enabled: false,
                onChanged: null,
              ),
              _buildDivider(),
              _buildCheckboxTile(
                title: L10n.of(context).settingsCategories,
                subtitle: L10n.of(context).settingsCategoryBreakdownAndTotals,
                checked: _includeCategories,
                enabled: true,
                onChanged: (value) {
                  setState(() => _includeCategories = value);
                },
              ),
              _buildDivider(),
              _buildCheckboxTile(
                title: L10n.of(context).settingsWallets,
                subtitle: L10n.of(context).settingsWalletBalancesAndHistory,
                checked: _includeWallets,
                enabled: true,
                onChanged: (value) {
                  setState(() => _includeWallets = value);
                },
              ),
            ]),
            SizedBox(height: AppSpacing.xl),

            // Export button
            _buildExportButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard() {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.primaryAccent.withValues(alpha: 0.08),
        borderRadius: AppSpacing.borderRadiusLg,
        border: Border.all(
          color: AppColors.primaryAccent.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Icon(Symbols.info_rounded, color: AppColors.primaryAccent),
          SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              L10n.of(context).settingsExportYourFinancialDataTo,
              style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(left: AppSpacing.sm, bottom: AppSpacing.sm),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.textMuted,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildSettingsCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primarySurface,
        borderRadius: AppSpacing.borderRadiusLg,
        border: Border.all(color: AppColors.glassBorder),
      ),
      // Transparent Material so the tiles' ink is visible over the coloured card.
      child: Material(
        type: MaterialType.transparency,
        borderRadius: AppSpacing.borderRadiusLg,
        clipBehavior: Clip.antiAlias,
        child: Column(children: children),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: AppColors.divider,
      indent: 56,
    );
  }

  Widget _buildDateRangeTile() {
    final df = ref.watch(dateFormatSettingProvider);
    final rangeText = _selectedDateRange != null
        ? '${AppDateFormatter.formatDate(_selectedDateRange!.start, df)} - ${AppDateFormatter.formatDate(_selectedDateRange!.end, df)}'
        : L10n.of(context).settingsExportAllTime;

    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.primaryAccent.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(Icons.date_range, color: AppColors.primaryAccent, size: 22),
      ),
      title: Text(
        L10n.of(context).settingsDateRange,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        rangeText,
        style: TextStyle(color: AppColors.textMuted, fontSize: 13),
      ),
      trailing: Icon(Icons.chevron_right, color: AppColors.textMuted),
      onTap: _selectDateRange,
    );
  }

  Widget _buildQuickDateOptions() {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        _buildQuickDateChip(
          L10n.of(context).settingsExportThisMonth,
          _getThisMonthRange(),
        ),
        _buildQuickDateChip(
          L10n.of(context).settingsExportLastMonth,
          _getLastMonthRange(),
        ),
        _buildQuickDateChip(
          L10n.of(context).settingsExportLast3Months,
          _getLast3MonthsRange(),
        ),
        _buildQuickDateChip(
          L10n.of(context).settingsExportThisYear,
          _getThisYearRange(),
        ),
        _buildQuickDateChip(L10n.of(context).settingsExportAllTime, null),
      ],
    );
  }

  Widget _buildQuickDateChip(String label, DateTimeRange? range) {
    final isSelected = range == null
        ? _selectedDateRange == null
        : (_selectedDateRange?.start == range.start &&
              _selectedDateRange?.end == range.end);

    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) {
        HapticFeedback.selectionClick();
        setState(() {
          _selectedDateRange = range;
        });
      },
      backgroundColor: AppColors.primarySurface,
      selectedColor: AppColors.primaryAccent.withValues(alpha: 0.2),
      labelStyle: TextStyle(
        color: isSelected ? AppColors.primaryAccent : AppColors.textSecondary,
        fontSize: 13,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected ? AppColors.primaryAccent : AppColors.glassBorder,
        ),
      ),
    );
  }

  Widget _buildFormatTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required String value,
    bool locked = false,
    bool badge = false,
  }) {
    final isSelected = _selectedFormat == value && !locked;

    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: (isSelected ? AppColors.primaryAccent : AppColors.textMuted)
              .withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isSelected ? AppColors.primaryAccent : AppColors.textMuted,
          size: 22,
        ),
      ),
      title: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (locked || badge) ...[const SizedBox(width: 8), _premiumBadge()],
        ],
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: AppColors.textMuted, fontSize: 13),
      ),
      trailing: locked
          ? Icon(Icons.lock_outline, color: AppColors.warning, size: 20)
          : Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.primaryAccent
                      : AppColors.textMuted,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryAccent,
                        ),
                      ),
                    )
                  : null,
            ),
      onTap: () {
        HapticFeedback.selectionClick();
        if (locked) {
          _showPdfUpgradePrompt();
        } else {
          setState(() {
            _selectedFormat = value;
          });
        }
      },
    );
  }

  Widget _premiumBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.warning.withValues(alpha: 0.4)),
      ),
      child: Text(
        L10n.of(context).settingsPremium,
        style: TextStyle(
          color: AppColors.warning,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  /// True once a PDF export has been paid for with an ad.
  Future<bool> _earnPdfExport() async {
    final quota = ref.read(aiQuotaProvider.notifier);
    await quota.refresh();
    if (!mounted) return false;
    if (ref.read(aiQuotaProvider).pdfExportCredits <= 0) {
      final earned = await earnWithAd(context, ref, RewardKind.pdfExport);
      if (!earned || !mounted) return false;
    }
    try {
      final spent = await ref.read(aiApiProvider).usePdfExport();
      await quota.refresh();
      return spent;
    } catch (e) {
      // Used to fail silently: the export just never started.
      if (mounted) {
        showSunriseSnack(context, '$e', tone: SnackTone.error);
      }
      return false;
    }
  }

  void _showPdfUpgradePrompt() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.picture_as_pdf_outlined, color: AppColors.warning),
            const SizedBox(width: 8),
            Text(
              L10n.of(context).settingsPdfReports,
              style: TextStyle(color: AppColors.textPrimary),
            ),
          ],
        ),
        content: Text(
          L10n.of(context).settingsExportPdfPremiumBody,
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(L10n.of(context).settingsNotNow),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              Navigator.pushNamed(context, '/premium', arguments: 'export');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.warning,
              foregroundColor: Colors.black,
            ),
            child: Text(L10n.of(context).settingsGoPremium),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckboxTile({
    required String title,
    required String subtitle,
    required bool checked,
    required bool enabled,
    required void Function(bool)? onChanged,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.primaryAccent.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          checked ? Icons.check_box : Icons.check_box_outline_blank,
          color: enabled
              ? (checked ? AppColors.primaryAccent : AppColors.textMuted)
              : AppColors.textMuted.withValues(alpha: 0.5),
          size: 22,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: enabled ? AppColors.textPrimary : AppColors.textMuted,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: AppColors.textMuted, fontSize: 13),
      ),
      onTap: enabled && onChanged != null
          ? () {
              HapticFeedback.selectionClick();
              onChanged(!checked);
            }
          : null,
    );
  }

  Widget _buildExportButton() {
    return ElevatedButton(
      onPressed: _isExporting ? null : _exportData,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryAccent,
        foregroundColor: AppColors.onAccent,
        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
        shape: RoundedRectangleBorder(borderRadius: AppSpacing.borderRadiusMd),
      ),
      child: _isExporting
          ? SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.onAccent,
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.download),
                SizedBox(width: AppSpacing.sm),
                Text(
                  L10n.of(
                    context,
                  ).settingsExportButton(_selectedFormat.toUpperCase()),
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
    );
  }

  Future<void> _selectDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange: _selectedDateRange,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.dark(
              primary: AppColors.primaryAccent,
              surface: AppColors.primarySurface,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDateRange = picked;
      });
    }
  }

  DateTimeRange _getThisMonthRange() {
    final now = DateTime.now();
    return DateTimeRange(start: DateTime(now.year, now.month, 1), end: now);
  }

  DateTimeRange _getLastMonthRange() {
    final now = DateTime.now();
    final lastMonth = DateTime(now.year, now.month - 1, 1);
    return DateTimeRange(
      start: lastMonth,
      end: DateTime(now.year, now.month, 0),
    );
  }

  DateTimeRange _getLast3MonthsRange() {
    final now = DateTime.now();
    return DateTimeRange(start: DateTime(now.year, now.month - 3, 1), end: now);
  }

  DateTimeRange _getThisYearRange() {
    final now = DateTime.now();
    return DateTimeRange(start: DateTime(now.year, 1, 1), end: now);
  }

  Future<void> _exportData() async {
    // CSV is free for everyone. A PDF report is Premium, or one per rewarded
    // ad: spend an export already earned, or offer the ad (which says that
    // Premium needs no ads) and spend the one it buys.
    if (_selectedFormat == 'pdf' && !ref.read(premiumProvider).isPremium) {
      if (!await _earnPdfExport()) return;
    }

    setState(() => _isExporting = true);

    try {
      final db = ref.read(databaseProvider);

      // Use DB-level JOIN query with date filtering
      final transactions = await db.getTransactionsForExport(
        start: _selectedDateRange?.start,
        end: _selectedDateRange?.end != null
            ? _selectedDateRange!.end.add(const Duration(days: 1))
            : null,
      );

      if (_selectedFormat == 'csv') {
        await _exportToCsv(transactions);
      } else {
        await _exportToPdf(transactions);
      }
      AnalyticsService().logDataExport(format: _selectedFormat);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(L10n.of(context).settingsExportFailed(e.toString())),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isExporting = false);
      }
    }
  }

  Future<void> _exportToCsv(List<ExportTransaction> transactions) async {
    // Build CSV content
    final buffer = StringBuffer();

    // Build header based on include options
    final headers = <String>['Date', 'Title', 'Amount', 'Type'];
    if (_includeCategories) headers.add('Category');
    if (_includeWallets) headers.add('Wallet');
    headers.add('Notes');
    buffer.writeln(headers.join(','));

    // Data rows
    for (final item in transactions) {
      final t = item.transaction;
      final date = DateFormat('yyyy-MM-dd').format(t.date);
      final title = _escapeCsv(t.title);
      final amount = (t.amount / 100.0).toStringAsFixed(2);
      final type = t.isIncome == true ? 'Income' : 'Expense';
      final notes = _escapeCsv(t.notes ?? '');

      final fields = <String>[date, title, amount, type];
      if (_includeCategories) fields.add(_escapeCsv(item.categoryName));
      if (_includeWallets) fields.add(_escapeCsv(item.walletName));
      fields.add(notes);

      buffer.writeln(fields.join(','));
    }

    // Save to file
    final directory = await getTemporaryDirectory();
    final dateStr = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final file = File('${directory.path}/the_accountant_export_$dateStr.csv');
    await file.writeAsString(buffer.toString());

    // Share file
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        subject: appL10n.settingsExportShareSubject,
      ),
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            L10n.of(context).settingsExportedCount(transactions.length),
          ),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }

  Future<void> _exportToPdf(List<ExportTransaction> transactions) async {
    final currency = ref.read(defaultCurrencyProvider);
    final currencySymbol = CurrencyInfo.getSymbol(currency);

    // Generate PDF — dateRange can be null for "All Time"
    final file = await PdfExportService.generateTransactionReport(
      transactions: transactions,
      dateRange: _selectedDateRange,
      currencySymbol: currencySymbol,
      includeCategories: _includeCategories,
      includeWallets: _includeWallets,
      dateFormat: ref.read(dateFormatSettingProvider),
      numberFormat: ref.read(numberFormatSettingProvider),
    );

    // Share the file
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        subject: appL10n.settingsExportPdfShareSubject,
      ),
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            L10n.of(context).settingsExportPdfGenerated(transactions.length),
          ),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }

  String _escapeCsv(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }
}
