import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:the_accountant/features/ads/reward_flow.dart';
import 'package:the_accountant/features/ads/rewarded_ads.dart';
import 'package:the_accountant/features/ai_assistant/providers/ai_quota_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:the_accountant/core/providers/theme_provider.dart';
import 'package:the_accountant/features/premium/providers/premium_provider.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';

/// Appearance: a live preview, the display mode and the colour themes.
///
/// A colour theme swaps only the accent, the sky and the mountains, never the
/// layout, and applies to light and dark alike.
class ThemeSelectionScreen extends ConsumerWidget {
  const ThemeSelectionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = L10n.of(context);
    final theme = ref.watch(themeProvider);
    final notifier = ref.read(themeProvider.notifier);
    final subscribed = ref.watch(premiumProvider).features.isUnlocked;
    // A subscription, or a trial earned by watching an ad.
    final unlocked = theme.premiumUnlocked;
    final trialEnds = subscribed ? null : notifier.trialEndsAt;
    final c = context.sunrise;
    final platform = MediaQuery.platformBrightnessOf(context);
    final effective = theme.brightnessFor(platform);
    final night = effective == Brightness.dark;
    final isDefault =
        theme.accent == SunriseAccent.fallback && theme.matchSystem;

    void pick(SunriseAccent accent) {
      if (accent.isPremium && !unlocked) {
        _tryAccent(context, ref, accent);
      } else {
        notifier.setAccent(accent);
      }
    }

    Widget choice(SunriseAccent accent) => _PaletteChoice(
      accent: accent,
      night: night,
      label: accentLabel(accent, l10n),
      isDefault: accent == SunriseAccent.fallback,
      defaultLabel: l10n.themeDefaultLabel,
      selected: theme.accent == accent,
      locked: accent.isPremium && !unlocked,
      onTap: () => pick(accent),
    );

    final others = SunriseAccent.values
        .where((a) => a != SunriseAccent.fallback)
        .toList(growable: false);

    return SunrisePushPage(
      title: l10n.appearanceTitle,
      actions: [
        AnimatedOpacity(
          duration: SunriseMotion.press,
          opacity: isDefault ? .4 : 1,
          child: Pressable(
            onTap: isDefault
                ? null
                : () {
                    notifier.setMode(ThemeMode.system);
                    notifier.setAccent(SunriseAccent.fallback);
                  },
            semanticLabel: l10n.themeReset,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
              child: Text(
                l10n.themeReset,
                style: SunriseType.label.copyWith(
                  color: c.accent,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ],
      bottom: subscribed
          ? null
          : SunriseButton(
              label: l10n.themeUnlockAll,
              icon: Symbols.workspace_premium_rounded,
              onPressed: () =>
                  Navigator.pushNamed(context, '/premium', arguments: 'themes'),
            ),
      children: [
        Semantics(
          label: l10n.themeNetWorthPreview,
          child: GradientCard(
            height: 174,
            padding: const EdgeInsets.fromLTRB(19, 18, 19, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.themeColorTheme,
                  style: SunriseType.label.copyWith(
                    color: c.onHero.withValues(alpha: .85),
                  ),
                ),
                const SizedBox(height: 4),
                AnimatedSwitcher(
                  duration: SunriseMotion.modal,
                  switchInCurve: SunriseMotion.emphasized,
                  transitionBuilder: (child, a) => FadeTransition(
                    opacity: a,
                    child: SlideTransition(
                      position: Tween(
                        begin: const Offset(0, .25),
                        end: Offset.zero,
                      ).animate(a),
                      child: child,
                    ),
                  ),
                  child: Text(
                    accentLabel(theme.accent, l10n),
                    key: ValueKey(theme.accent),
                    style: SunriseType.balance.copyWith(
                      color: c.onHero,
                      fontSize: 34,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                HeroTag(
                  icon: night
                      ? Symbols.dark_mode_rounded
                      : Symbols.light_mode_rounded,
                  label: theme.matchSystem
                      ? '${night ? l10n.themeDark : l10n.themeLight} · ${l10n.themeSystem}'
                      : (night ? l10n.themeDark : l10n.themeLight),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          l10n.themeDisplayMode,
          style: SunriseType.section.copyWith(color: c.ink, fontSize: 17),
        ),
        const SizedBox(height: 11),
        SunriseSegmented<ThemeMode>(
          height: 47,
          value: theme.mode,
          onChanged: notifier.setMode,
          options: [
            SegmentOption(
              ThemeMode.light,
              l10n.themeLight,
              icon: Symbols.light_mode_rounded,
            ),
            SegmentOption(
              ThemeMode.dark,
              l10n.themeDark,
              icon: Symbols.dark_mode_rounded,
            ),
            SegmentOption(
              ThemeMode.system,
              l10n.themeSystem,
              icon: Symbols.contrast_rounded,
            ),
          ],
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.themeColorTheme,
                style: SunriseType.section.copyWith(color: c.ink, fontSize: 17),
              ),
            ),
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: c.accent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              accentLabel(theme.accent, l10n),
              style: SunriseType.label.copyWith(
                color: c.accent,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        if (trialEnds != null) ...[
          const SizedBox(height: 10),
          SunrisePill(
            icon: Symbols.timer_rounded,
            label: l10n.themeTrialUntil(
              DateFormat.jm(
                Localizations.localeOf(context).toString(),
              ).format(trialEnds),
            ),
          ),
        ],
        const SizedBox(height: 11),
        choice(SunriseAccent.fallback),
        const SizedBox(height: 9),
        for (var i = 0; i < others.length; i += 2) ...[
          Row(
            children: [
              Expanded(child: choice(others[i])),
              const SizedBox(width: 9),
              Expanded(
                child: i + 1 < others.length
                    ? choice(others[i + 1])
                    : const SizedBox.shrink(),
              ),
            ],
          ),
          const SizedBox(height: 9),
        ],
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Symbols.workspace_premium_rounded, size: 17, color: c.accent),
            const SizedBox(width: 7),
            Flexible(
              child: Text(
                l10n.themeAllIncluded,
                textAlign: TextAlign.center,
                style: SunriseType.caption.copyWith(color: c.muted),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// A locked accent: watch an ad for a day of every premium theme, starting
  /// with this one, or go Premium.
  static Future<void> _tryAccent(
    BuildContext context,
    WidgetRef ref,
    SunriseAccent accent,
  ) async {
    final earned = await earnWithAd(context, ref, RewardKind.themeTrial);
    if (!earned) return;

    await ref.read(aiQuotaProvider.notifier).refresh();
    final ends =
        ref.read(aiQuotaProvider).themeTrialEndsAt ??
        DateTime.now().add(const Duration(hours: 24));
    final theme = ref.read(themeProvider.notifier);
    await theme.startTrial(ends);
    theme.setAccent(accent);
  }

  /// The accent's name as the user reads it (stored names stay English).
  static String accentLabel(SunriseAccent accent, L10n l10n) =>
      switch (accent) {
        SunriseAccent.alpine => l10n.themeAccentAlpine,
        SunriseAccent.sunrise => l10n.themeAccentSunrise,
        SunriseAccent.sapphire => l10n.themeAccentSapphire,
        SunriseAccent.emerald => l10n.themeAccentEmerald,
        SunriseAccent.ruby => l10n.themeAccentRuby,
        SunriseAccent.amethyst => l10n.themeAccentAmethyst,
        SunriseAccent.graphite => l10n.themeAccentGraphite,
      };

  /// "Sunrise Light", "Sapphire Dark", ... for the More screen.
  static String currentLabel(ThemeState theme, Brightness platform, L10n l10n) {
    final dark = theme.brightnessFor(platform) == Brightness.dark;
    if (theme.accent == SunriseAccent.sunrise) {
      return dark ? l10n.themeSunriseDark : l10n.themeSunriseLight;
    }
    // "Alpine Light", "Sapphire Dark", ...
    return l10n.themeAppearanceValue(
      accentLabel(theme.accent, l10n),
      dark ? l10n.themeDark : l10n.themeLight,
    );
  }
}

/// One colour theme: its peak, its name and a check when chosen.
///
/// Choosing one brings the check in with a small scale-up and a fade, so the
/// pick reads as settled rather than swapped.
class _PaletteChoice extends StatelessWidget {
  const _PaletteChoice({
    required this.accent,
    required this.night,
    required this.label,
    required this.isDefault,
    required this.defaultLabel,
    required this.selected,
    required this.locked,
    required this.onTap,
  });

  final SunriseAccent accent;
  final bool night;
  final String label;
  final bool isDefault;
  final String defaultLabel;
  final bool selected;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sunrise;
    return Semantics(
      selected: selected,
      button: true,
      label: label,
      child: Pressable(
        onTap: onTap,
        haptic: true,
        child: AnimatedContainer(
          duration: SunriseMotion.tab,
          curve: SunriseMotion.standard,
          height: 57,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: selected ? c.tintOrange : c.surface,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(
              color: selected ? c.accent : c.tabBarBorder,
              width: selected ? 1.6 : 1,
            ),
            boxShadow: selected ? null : c.cardShadow,
          ),
          child: Row(
            children: [
              AlpinePeak(accent: accent, night: night),
              const SizedBox(width: 9),
              // One flexible block: a spacer beside it took half the room and cut
              // the longer names short.
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          label,
                          maxLines: 1,
                          style: SunriseType.rowTitle.copyWith(
                            color: c.ink,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    if (isDefault) ...[
                      const SizedBox(width: 6),
                      Text(
                        defaultLabel,
                        style: SunriseType.caption.copyWith(color: c.muted),
                      ),
                    ],
                  ],
                ),
              ),
              AnimatedSwitcher(
                duration: SunriseMotion.tab,
                transitionBuilder: (child, a) => FadeTransition(
                  opacity: a,
                  child: ScaleTransition(
                    scale: Tween(begin: .6, end: 1.0).animate(
                      CurvedAnimation(parent: a, curve: Curves.easeOutBack),
                    ),
                    child: child,
                  ),
                ),
                child: selected
                    ? Container(
                        key: const ValueKey('on'),
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: c.accent,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Symbols.check_rounded,
                          size: 14,
                          weight: 700,
                          color: c.onFill,
                        ),
                      )
                    : locked
                    ? Icon(
                        Symbols.lock_rounded,
                        key: const ValueKey('lock'),
                        size: 17,
                        color: c.subtle,
                      )
                    : const SizedBox(key: ValueKey('off'), width: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
