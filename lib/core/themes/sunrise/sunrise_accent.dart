import 'package:material_ui/material_ui.dart';

/// The colour a theme is "about": its accent, the sky at the top of every
/// screen and the mountains in the hero cards.
///
/// Alpine is the default and, with Sunrise, free; the other five are premium.
/// Picking one swaps only these values, never neutrals, surfaces or the
/// positive and negative colours, so every accent keeps the contrast Alpine was
/// designed with and a premium theme can never make an amount unreadable.
enum SunriseAccent {
  alpine('Alpine', isPremium: false),
  sunrise('Sunrise', isPremium: false),
  sapphire('Sapphire'),
  emerald('Emerald'),
  ruby('Ruby'),
  amethyst('Amethyst'),
  graphite('Graphite');

  const SunriseAccent(this.storageName, {this.isPremium = true});

  /// What is written to preferences. English on purpose: it is data, not copy.
  final String storageName;
  final bool isPremium;

  /// What a new install starts with.
  static const SunriseAccent fallback = alpine;

  static List<SunriseAccent> get premium =>
      values.where((a) => a.isPremium).toList(growable: false);

  /// Read a stored name back, including the names older builds wrote.
  ///
  /// "Midnight" was the grey premium theme before the redesign renamed it.
  static SunriseAccent? fromStorage(String? name) {
    if (name == null) return null;
    if (name == 'Midnight') return graphite;
    for (final accent in values) {
      if (accent.storageName == name) return accent;
    }
    return null;
  }

  AccentSwatch swatch(Brightness brightness) => _swatches.putIfAbsent(
    (this, brightness),
    () => brightness == Brightness.dark
        ? _seed.night(this == alpine)
        : _seed.day(this == alpine),
  );

  _AccentSeed get _seed => _seeds[this]!;

  /// The landscape's sky, ridge and forest, for drawings that are not tied to
  /// the theme in force (the swatches on Appearance).
  Color get sky => _seed.sky;
  Color get ridge => _seed.ridge;
  Color get forest => _seed.forest;
}

final Map<(SunriseAccent, Brightness), AccentSwatch> _swatches = {};

/// Everything an accent decides, for one brightness.
@immutable
class AccentSwatch {
  const AccentSwatch({
    required this.gradient,
    required this.header,
    required this.orbHighlight,
    required this.accent,
    required this.accentText,
    required this.onAccent,
    required this.washTop,
    required this.washMid,
    required this.washLow,
    required this.washShortTop,
    required this.barIdle,
    required this.tintAccent,
    required this.tintAccentSoft,
    required this.glow,
    required this.hero,
    required this.heroBloom,
    required this.onHero,
    required this.scene,
  });

  /// Three stops of the main fill: primary buttons, Add, the selected
  /// category. Close to the flat accent, with just enough travel to catch light.
  final List<Color> gradient;

  /// Three stops of the full-bleed header behind Add.
  final List<Color> header;

  /// The bright centre of the AI orb.
  final Color orbHighlight;
  final Color accent;
  final Color accentText;

  /// Text and icons on [accent] and [gradient]. White by day; a deep ink at
  /// night, where the accent is a pale tint.
  final Color onAccent;
  final Color washTop;
  final Color washMid;
  final Color washLow;
  final Color washShortTop;
  final Color barIdle;

  /// Tinted fill for accent icon tiles.
  final Color tintAccent;

  /// A second, slightly deeper tint.
  final Color tintAccentSoft;

  /// What the coloured shadows under filled surfaces are tinted with.
  final Color glow;

  /// The sky behind the mountains in hero cards, start to end.
  final List<Color> hero;

  /// A soft glow low on the right of the hero sky, or transparent.
  final Color heroBloom;

  /// Text and icons on the hero sky.
  final Color onHero;

  /// The mountains themselves.
  final SceneColors scene;
}

/// The colours of the mountain range drawn into hero cards and the splash.
///
/// [ranges] run from the farthest ridge to the nearest; [trees] is the forest
/// on the front slopes. At night [snow] caps the main peak and [orb] is the
/// moon; by day [orb] is the sun.
@immutable
class SceneColors {
  const SceneColors({
    required this.orb,
    required this.ranges,
    required this.trees,
    required this.snow,
    required this.birds,
    required this.night,
  });

  final Color orb;
  final List<Color> ranges;
  final Color trees;
  final Color snow;
  final Color birds;
  final bool night;

  static SceneColors lerp(SceneColors a, SceneColors b, double t) {
    if (a.ranges.length != b.ranges.length) return t < .5 ? a : b;
    Color l(Color x, Color y) => Color.lerp(x, y, t)!;
    return SceneColors(
      orb: l(a.orb, b.orb),
      ranges: [
        for (var i = 0; i < a.ranges.length; i++) l(a.ranges[i], b.ranges[i]),
      ],
      trees: l(a.trees, b.trees),
      snow: l(a.snow, b.snow),
      birds: l(a.birds, b.birds),
      night: t < .5 ? a.night : b.night,
    );
  }
}

Color _mix(Color a, Color b, double t) => Color.lerp(a, b, t)!;
const _white = Color(0xFFFFFFFF);
const _black = Color(0xFF000000);

/// The night card colour, which accent tints are mixed into.
const _nightCard = Color(0xFF192136);

/// The five colours each theme is drawn from: its accent by day and by night,
/// and the sky, ridges and forest of its landscape.
class _AccentSeed {
  const _AccentSeed(
    this.dayAccent,
    this.nightAccent,
    this.sky,
    this.ridge,
    this.forest,
  );

  final Color dayAccent;
  final Color nightAccent;
  final Color sky;
  final Color ridge;
  final Color forest;

  AccentSwatch day(bool alpine) {
    final a = dayAccent;
    return AccentSwatch(
      gradient: [_mix(a, _white, .14), a, _mix(a, _black, .1)],
      header: [_mix(sky, _white, .4), sky, ridge],
      orbHighlight: _mix(sky, _white, .55),
      accent: a,
      accentText: _mix(a, _black, .14),
      onAccent: _white,
      washTop: alpine ? const Color(0xFFE5E1FF) : _mix(_white, sky, .46),
      washMid: alpine ? const Color(0xFFEDEAFE) : _mix(_white, sky, .24),
      washLow: alpine ? const Color(0xFFF6F5FC) : const Color(0xFFF7F8FC),
      washShortTop: alpine ? const Color(0xFFEAE6FF) : _mix(_white, sky, .34),
      barIdle: _mix(_white, a, .28),
      tintAccent: _mix(_white, a, .12),
      tintAccentSoft: _mix(_white, a, .18),
      glow: a,
      hero: alpine
          ? const [Color(0xFFBBAEFF), Color(0xFFFFE1D7)]
          : [_mix(sky, _white, .17), const Color(0xFFFFF3E6)],
      heroBloom: const Color(0x00FFFFFF),
      onHero: alpine ? const Color(0xFF241C4A) : const Color(0xFF211D3C),
      scene: SceneColors(
        orb: const Color(0xFFFFF6D9),
        ranges: alpine
            ? const [Color(0xFFB29AEA), Color(0xFF8C78DF), Color(0xFF6F54C3)]
            : [_mix(ridge, sky, .4), ridge, _mix(ridge, forest, .5)],
        trees: alpine ? const Color(0xFF463383) : forest,
        snow: _white,
        birds: alpine ? const Color(0xFF5B488B) : _mix(forest, _white, .2),
        night: false,
      ),
    );
  }

  AccentSwatch night(bool alpine) {
    final a = nightAccent;
    final ink = alpine ? const Color(0xFF191437) : _mix(forest, _black, .62);
    return AccentSwatch(
      gradient: [_mix(a, _white, .28), a, _mix(a, _black, .06)],
      header: [
        _mix(ridge, _nightCard, .2),
        _mix(forest, _nightCard, .3),
        _nightCard,
      ],
      orbHighlight: _mix(a, _white, .5),
      accent: a,
      accentText: _mix(a, _white, .22),
      onAccent: ink,
      washTop: alpine
          ? const Color(0xFF1F2547)
          : _mix(const Color(0xFF16213A), forest, .45),
      washMid: alpine
          ? const Color(0xFF141B33)
          : _mix(const Color(0xFF0F1628), forest, .16),
      washLow: const Color(0xFF0D1222),
      washShortTop: alpine
          ? const Color(0xFF1A2140)
          : _mix(const Color(0xFF131C33), forest, .32),
      barIdle: alpine ? const Color(0xFF57518B) : _mix(_nightCard, a, .36),
      tintAccent: alpine ? const Color(0xFF2B3053) : _mix(_nightCard, a, .13),
      tintAccentSoft: _mix(_nightCard, a, .2),
      glow: _mix(a, _black, .2),
      hero: alpine
          ? const [Color(0xFF222954), Color(0xFF393E80), Color(0xFF6856AC)]
          : [
              _mix(const Color(0xFF0D1733), forest, .42),
              _mix(const Color(0xFF142142), ridge, .61),
            ],
      heroBloom: alpine ? const Color(0xFFA481DF) : const Color(0x00000000),
      onHero: _white,
      scene: SceneColors(
        orb: const Color(0xFFFFF9DF),
        ranges: alpine
            ? const [
                Color(0xFF807ADA),
                Color(0xFF5856AB),
                Color(0xFF38397F),
                Color(0xFF25285D),
              ]
            : [
                _mix(ridge, sky, .4),
                _mix(forest, ridge, .68),
                _mix(ridge, forest, .5),
                _mix(const Color(0xFF070C1A), forest, .65),
              ],
        trees: alpine
            ? const Color(0xFF121637)
            : _mix(const Color(0xFF070C1A), forest, .4),
        snow: alpine ? const Color(0xFFC1B5FA) : sky,
        birds: _white,
        night: true,
      ),
    );
  }
}

const Map<SunriseAccent, _AccentSeed> _seeds = {
  SunriseAccent.alpine: _AccentSeed(
    Color(0xFF6744DF),
    Color(0xFFB9ABFF),
    Color(0xFFC4B8FF),
    Color(0xFF8372DC),
    Color(0xFF403582),
  ),
  SunriseAccent.sunrise: _AccentSeed(
    Color(0xFFBB4312),
    Color(0xFFFFAD77),
    Color(0xFFFFDB9F),
    Color(0xFFFB8D46),
    Color(0xFFBB3552),
  ),
  SunriseAccent.sapphire: _AccentSeed(
    Color(0xFF2056BE),
    Color(0xFF92C4FF),
    Color(0xFFA5DCFF),
    Color(0xFF448FED),
    Color(0xFF274497),
  ),
  SunriseAccent.emerald: _AccentSeed(
    Color(0xFF047655),
    Color(0xFF66E4BE),
    Color(0xFFA8F0D6),
    Color(0xFF25BA91),
    Color(0xFF12614E),
  ),
  SunriseAccent.ruby: _AccentSeed(
    Color(0xFFBC224D),
    Color(0xFFFF99B0),
    Color(0xFFFFC2CD),
    Color(0xFFF45B82),
    Color(0xFF9E2148),
  ),
  SunriseAccent.amethyst: _AccentSeed(
    Color(0xFF8334BD),
    Color(0xFFDB9EFF),
    Color(0xFFE4C0FF),
    Color(0xFFB167E5),
    Color(0xFF6B249C),
  ),
  SunriseAccent.graphite: _AccentSeed(
    Color(0xFF42546C),
    Color(0xFFC2CFDF),
    Color(0xFFD3DCE5),
    Color(0xFF78899D),
    Color(0xFF26344A),
  ),
};
