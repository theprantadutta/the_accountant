import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise_page.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_accountant/core/themes/app_colors.dart';
import 'package:the_accountant/core/themes/app_spacing.dart';
import 'package:the_accountant/core/themes/app_typography.dart';
import 'package:the_accountant/core/utils/date_utils.dart';
import 'package:the_accountant/core/utils/time_formatter.dart';
import 'package:the_accountant/features/settings/providers/settings_provider.dart';
import 'package:the_accountant/features/notifications/models/notification_item.dart';
import 'package:the_accountant/features/notifications/providers/notification_history_provider.dart';
import 'package:the_accountant/features/notifications/widgets/notification_tile.dart';
import 'package:the_accountant/shared/widgets/shimmer_loading.dart';

class NotificationInboxScreen extends ConsumerStatefulWidget {
  const NotificationInboxScreen({super.key});

  @override
  ConsumerState<NotificationInboxScreen> createState() =>
      _NotificationInboxScreenState();
}

class _NotificationInboxScreenState
    extends ConsumerState<NotificationInboxScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Load notifications when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(notificationHistoryProvider.notifier).refresh();
    });

    // Add scroll listener for infinite scrolling
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(notificationHistoryProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(notificationHistoryProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(L10n.of(context).settingsNotifications),
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const BackButtonIcon(),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          if (state.unreadCount > 0)
            TextButton(
              onPressed: () {
                HapticFeedback.lightImpact();
                ref.read(notificationHistoryProvider.notifier).markAllAsRead();
              },
              child: Text(
                L10n.of(context).notifMarkAllRead,
                style: AppTypography.labelMedium.copyWith(
                  color: AppColors.primaryAccent,
                ),
              ),
            ),
          AppSpacing.gapHSm,
        ],
      ),
      body: CappedBody(
        child: RefreshIndicator(
          onRefresh: () =>
              ref.read(notificationHistoryProvider.notifier).refresh(),
          color: AppColors.primaryAccent,
          backgroundColor: AppColors.primarySurface,
          child: _buildBody(state),
        ),
      ),
    );
  }

  Widget _buildBody(NotificationHistoryState state) {
    if (state.isLoading && state.notifications.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ShimmerCard(height: 72),
          SizedBox(height: 12),
          ShimmerCard(height: 72),
          SizedBox(height: 12),
          ShimmerCard(height: 72),
          SizedBox(height: 12),
          ShimmerCard(height: 72),
          SizedBox(height: 12),
          ShimmerCard(height: 72),
        ],
      );
    }

    if (state.errorMessage != null && state.notifications.isEmpty) {
      return _buildErrorState(state.errorMessage!);
    }

    if (state.notifications.isEmpty) {
      return const NotificationEmptyState();
    }

    return _buildNotificationList(state);
  }

  Widget _buildErrorState(String message) {
    return Center(
      child: Padding(
        padding: AppSpacing.paddingXl,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 48, color: AppColors.error),
            AppSpacing.gapLg,
            Text(
              message,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            AppSpacing.gapLg,
            TextButton(
              onPressed: () =>
                  ref.read(notificationHistoryProvider.notifier).refresh(),
              child: Text(
                L10n.of(context).notifTryAgain,
                style: AppTypography.labelMedium.copyWith(
                  color: AppColors.primaryAccent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationList(NotificationHistoryState state) {
    final groupedNotifications = _groupNotificationsByDate(state.notifications);

    return ListView.builder(
      controller: _scrollController,
      padding: EdgeInsets.only(bottom: AppSpacing.xxl),
      itemCount: groupedNotifications.length + (state.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == groupedNotifications.length) {
          return Padding(
            padding: AppSpacing.paddingLg,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final item = groupedNotifications[index];

        if (item is String) {
          // Date header
          return NotificationDateHeader(title: item);
        } else if (item is NotificationItem) {
          // Notification tile
          return Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.xs,
            ),
            child: NotificationTile(
              dateFormat: ref.watch(settingsProvider).dateFormat,
              notification: item,
              onTap: () => _onNotificationTap(item),
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  List<dynamic> _groupNotificationsByDate(
    List<NotificationItem> notifications,
  ) {
    final List<dynamic> grouped = [];
    String? lastDateGroup;

    for (final notification in notifications) {
      final dateGroup = _getDateGroup(notification.createdAt);

      if (dateGroup != lastDateGroup) {
        grouped.add(dateGroup);
        lastDateGroup = dateGroup;
      }

      grouped.add(notification);
    }

    return grouped;
  }

  String _getDateGroup(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final notificationDate = DateTime(date.year, date.month, date.day);

    final l10n = L10n.of(context);
    if (notificationDate == today) {
      return l10n.dateToday;
    } else if (notificationDate == yesterday) {
      return l10n.dateYesterday;
    } else if (now.difference(date).inDays < 7) {
      return l10n.notifGroupThisWeek;
    } else if (now.difference(date).inDays < 30) {
      return l10n.notifGroupThisMonth;
    } else {
      return l10n.budgetEarlier;
    }
  }

  void _onNotificationTap(NotificationItem notification) {
    HapticFeedback.lightImpact();

    // Mark as read if not already
    if (!notification.isRead) {
      ref
          .read(notificationHistoryProvider.notifier)
          .markAsRead(notification.id);
    }

    // Show notification detail in a bottom sheet
    _showNotificationDetail(notification);
  }

  void _showNotificationDetail(NotificationItem notification) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: AppSpacing.paddingXl,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.glassBorder,
                  borderRadius: AppSpacing.borderRadiusFull,
                ),
              ),
            ),
            AppSpacing.gapXl,
            // Icon and title
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: notification.type.color.withValues(alpha: 0.15),
                    borderRadius: AppSpacing.borderRadiusMd,
                  ),
                  child: Icon(
                    notification.type.icon,
                    color: notification.type.color,
                    size: AppSpacing.iconMd,
                  ),
                ),
                AppSpacing.gapHMd,
                Expanded(
                  child: Text(
                    notification.title,
                    style: AppTypography.titleMedium,
                  ),
                ),
              ],
            ),
            AppSpacing.gapLg,
            // Body
            Text(
              notification.body,
              style: AppTypography.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            AppSpacing.gapLg,
            // Time
            Text(
              _formatDateTime(notification.createdAt),
              style: AppTypography.labelSmall.copyWith(
                color: AppColors.textMuted,
              ),
            ),
            AppSpacing.gapXxl,
          ],
        ),
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final notificationDate = DateTime(
      dateTime.year,
      dateTime.month,
      dateTime.day,
    );

    final l10n = L10n.of(context);
    String dateStr;
    if (notificationDate == today) {
      dateStr = l10n.dateToday;
    } else if (notificationDate == yesterday) {
      dateStr = l10n.dateYesterday;
    } else {
      dateStr = CustomDateUtils.formatShortDate(
        dateTime,
        dateFormat: ref.read(settingsProvider).dateFormat,
      );
    }

    return l10n.notifDateAtTime(
      dateStr,
      AppTimeFormatter.of(context, dateTime),
    );
  }
}
