import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:the_accountant/core/themes/app_colors.dart';
import 'package:the_accountant/core/themes/app_spacing.dart';
import 'package:the_accountant/core/themes/app_typography.dart';
import 'package:the_accountant/core/utils/date_utils.dart';
import 'package:the_accountant/features/notifications/models/notification_item.dart';

class NotificationTile extends StatelessWidget {
  final NotificationItem notification;
  final VoidCallback onTap;

  /// How the user writes dates, for one older than a week.
  final String dateFormat;

  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
    required this.dateFormat,
  });

  @override
  Widget build(BuildContext context) {
    final isRead = notification.isRead;
    final typeColor = notification.type.color;
    final typeIcon = notification.type.icon;

    return InkWell(
      onTap: onTap,
      borderRadius: AppSpacing.borderRadiusMd,
      child: Container(
        padding: AppSpacing.paddingMd,
        decoration: BoxDecoration(
          color: isRead
              ? Colors.transparent
              : AppColors.primaryAccent.withValues(alpha: 0.05),
          borderRadius: AppSpacing.borderRadiusMd,
          border: Border.all(
            color: isRead
                ? AppColors.glassBorder.withValues(alpha: 0.3)
                : AppColors.primaryAccent.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon container
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: typeColor.withValues(alpha: 0.15),
                borderRadius: AppSpacing.borderRadiusMd,
              ),
              child: Icon(typeIcon, color: typeColor, size: AppSpacing.iconSm),
            ),
            AppSpacing.gapHMd,
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: AppTypography.labelLarge.copyWith(
                            fontWeight: isRead
                                ? FontWeight.w500
                                : FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (!isRead)
                        Container(
                          width: 8,
                          height: 8,
                          margin: EdgeInsets.only(left: AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: AppColors.primaryAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  AppSpacing.gapXs,
                  Text(
                    notification.body,
                    style: AppTypography.bodySmall.copyWith(
                      // Read is told by the missing dot and tint. Faded text
                      // as well made it too faint to read again.
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AppSpacing.gapSm,
                  Text(
                    _formatTimeAgo(context, notification.createdAt),
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTimeAgo(BuildContext context, DateTime dateTime) {
    final l10n = L10n.of(context);
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return l10n.aiJustNow;
    } else if (difference.inMinutes < 60) {
      return l10n.notifMinutesAgo(difference.inMinutes);
    } else if (difference.inHours < 24) {
      return l10n.notifHoursAgo(difference.inHours);
    } else if (difference.inDays < 7) {
      return l10n.notifDaysAgo(difference.inDays);
    } else {
      return CustomDateUtils.formatShortDate(dateTime, dateFormat: dateFormat);
    }
  }
}

/// Empty state widget when there are no notifications.
class NotificationEmptyState extends StatelessWidget {
  const NotificationEmptyState({super.key});

  @override
  Widget build(BuildContext context) => Center(
    child: EmptyState(
      icon: Symbols.notifications_rounded,
      title: L10n.of(context).notifNoNotificationsYet,
      message: L10n.of(context).notifWhenYouReceiveNotificationsThey,
    ),
  );
}

/// Section header for date grouping.
class NotificationDateHeader extends StatelessWidget {
  final String title;

  const NotificationDateHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.md,
        right: AppSpacing.md,
        top: AppSpacing.lg,
        bottom: AppSpacing.sm,
      ),
      child: Text(
        title,
        style: AppTypography.labelMedium.copyWith(
          color: AppColors.textMuted,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
