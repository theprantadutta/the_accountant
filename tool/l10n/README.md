# Adding a language

1. **Is it worth it?** Look for real money-app words: `tool/store/keywords.py`
   (see `docs/store_listing/KEYWORDS.md`).
2. **Can the font draw it?** DM Sans, as bundled, has no Turkish ğ ş İ and no
   Vietnamese. Other scripts use the phone's own font.
3. `python tool/l10n/split.py`, then translate by [`BRIEF.md`](BRIEF.md), one
   helper per language. Give it the language code, the store name and the
   keywords. Everything goes in `build/l10n/<code>/`.
4. `python tool/l10n/check.py <code>` writes `lib/l10n/app_<code>.arb` when it is
   clean. **Do not run it again after editing the ARB by hand:** it starts from
   the parts and would undo your edit.
5. Put the results where they belong:
   - `store.json`: `title`, `short`, `full` to `docs/store_listing/<locale>.json`;
     `ios_subtitle`, `ios_keywords` to `ios_keywords.json` there.
   - `shots.json` to `tool/screenshots/locales/<code>.json`.
   - The code: `lib/core/providers/locale_provider.dart`; `LANGUAGES` in
     `tool/screenshots/capture.py`; `LATIN` or `RTL` in `render.py`.
   - `splashTagline`: `AlpineSplash.kt` (Android) and `AlpineSplash.swift` (iOS).
   - `CFBundleLocalizations` in `ios/Runner/Info.plist`.
   - The backend: `Languages` in `AiPrompts.cs` (AI replies) and the list in
     `wwwroot/marketing.html`.
   - "Fifteen languages" in every `docs/store_listing/*.json`.
6. `flutter gen-l10n`, `dart format lib/l10n/generated`, add the language to
   `test/features/responsive_layout_test.dart`, then run all the tests.
