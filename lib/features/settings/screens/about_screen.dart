import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:the_accountant/core/themes/app_colors.dart';
import 'package:the_accountant/core/themes/app_spacing.dart';
import 'package:the_accountant/features/legal/legal_document_viewer.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(L10n.of(context).settingsAbout),
      ),
      body: CappedBody(
        child: FutureBuilder<PackageInfo>(
          future: PackageInfo.fromPlatform(),
          builder: (context, snapshot) {
            final version = snapshot.data?.version ?? '...';
            final build = snapshot.data?.buildNumber ?? '...';

            return ListView(
              padding: EdgeInsets.all(AppSpacing.md),
              children: [
                // App logo and name
                _buildAppHeader(context),
                SizedBox(height: AppSpacing.xl),

                // Version info
                SettingsGroup(
                  children: [
                    SettingsRow(
                      icon: Symbols.info_rounded,
                      title: 'Version',
                      value: version,
                      trailing: SettingsTrailing.none,
                    ),
                    SettingsRow(
                      icon: Symbols.tag_rounded,
                      title: 'Build',
                      value: build,
                      trailing: SettingsTrailing.none,
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.md),

                // Links
                SettingsGroup(
                  children: [
                    SettingsRow(
                      icon: Symbols.shield_lock_rounded,
                      title: L10n.of(context).settingsPrivacyPolicy,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LegalDocumentViewer(
                            title: L10n.of(context).settingsPrivacyPolicy,
                            assetPath: 'assets/legal/privacy.md',
                          ),
                        ),
                      ),
                    ),
                    SettingsRow(
                      icon: Symbols.description_rounded,
                      title: L10n.of(context).settingsTermsOfService,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LegalDocumentViewer(
                            title: L10n.of(context).settingsTermsOfService,
                            assetPath: 'assets/legal/terms.md',
                          ),
                        ),
                      ),
                    ),
                    SettingsRow(
                      icon: Symbols.receipt_long_rounded,
                      title: L10n.of(context).settingsRefundPolicy,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LegalDocumentViewer(
                            title: L10n.of(context).settingsRefundPolicy,
                            assetPath: 'assets/legal/refund.md',
                          ),
                        ),
                      ),
                    ),
                    SettingsRow(
                      icon: Symbols.code_rounded,
                      title: L10n.of(context).settingsOpenSourceLicenses,
                      onTap: () => _showLicenses(context, version),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.md),

                // Developer info
                SettingsGroup(
                  children: [
                    SettingsRow(
                      icon: Symbols.person_rounded,
                      title: L10n.of(context).settingsMeetTheDeveloper,
                      onTap: () => _showDeveloperDialog(context, version),
                    ),
                  ],
                ),
                SizedBox(height: AppSpacing.xl),

                // Copyright
                Center(
                  child: Text(
                    '\u00a9 ${DateTime.now().year} The Accountant\nAll rights reserved.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                  ),
                ),
                SizedBox(height: AppSpacing.lg),

                // Made with love
                Center(
                  child: Text(
                    L10n.of(context).settingsMadeWithLoveForPersonal,
                    style: TextStyle(color: AppColors.textMuted, fontSize: 12),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildAppHeader(BuildContext context) {
    return Column(
      children: [
        // The mark fills the middle two fifths of its picture.
        ClipRect(
          child: Align(
            widthFactor: .44,
            heightFactor: .44,
            child: Image.asset(
              'assets/launcher/splash-glyph.png',
              width: 232,
              height: 232,
            ),
          ),
        ),
        SizedBox(height: AppSpacing.lg),
        Text(
          'The Accountant',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: AppSpacing.xs),
        Text(
          L10n.of(context).settingsAboutTagline,
          style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _showLicenses(BuildContext context, String version) {
    showLicensePage(
      context: context,
      applicationName: 'The Accountant',
      applicationVersion: version,
      applicationIcon: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(
          Icons.account_balance_wallet,
          size: 32,
          color: AppColors.onAccent,
        ),
      ),
    );
  }

  void _showDeveloperDialog(BuildContext context, String version) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: AppColors.primarySurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppColors.glassBorder),
        ),
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: AppColors.primaryAccent,
                    size: 22,
                  ),
                  SizedBox(width: AppSpacing.sm),
                  Text(
                    L10n.of(context).settingsAboutTheAccountant,
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSpacing.lg),

              // App icon
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryAccent.withValues(alpha: 0.3),
                      blurRadius: 16,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.account_balance_wallet,
                  size: 36,
                  color: AppColors.onAccent,
                ),
              ),
              SizedBox(height: AppSpacing.sm),

              // Version
              Text(
                L10n.of(context).settingsAboutVersion(version),
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ),
              SizedBox(height: AppSpacing.md),

              // Description
              Text(
                L10n.of(context).settingsAboutDescription,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14),
              ),
              SizedBox(height: AppSpacing.lg),

              // Developer label
              Text(
                L10n.of(context).settingsDevelopedMaintainedBy,
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: AppSpacing.sm),

              // Developer button
              GestureDetector(
                onTap: () => _launchUrl('https://pranta.dev'),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryAccent.withValues(alpha: 0.3),
                        blurRadius: 12,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.link, color: AppColors.onAccent, size: 18),
                      SizedBox(width: AppSpacing.xs),
                      Text(
                        L10n.of(context).settingsPrantaDutta,
                        style: TextStyle(
                          color: AppColors.onAccent,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.lg),

              // Copyright
              Text(
                '\u00a9 ${DateTime.now().year} Pranta Dutta. All rights reserved.',
                style: TextStyle(color: AppColors.textMuted, fontSize: 12),
              ),
              SizedBox(height: AppSpacing.lg),

              // Close button
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.primaryElevated,
                    foregroundColor: AppColors.textPrimary,
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: AppColors.glassBorder),
                    ),
                  ),
                  child: Text(
                    L10n.of(context).settingsClose,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
