# iOS release 6.1.0: notes for the Mac session

Written on Windows, last updated 2026-12-30, when the Mac session was done. What it
found is under "What the Mac session found" at the end.

**To do the whole release without help, follow [`MAC_AUTOPILOT.md`](MAC_AUTOPILOT.md)**
and use this page for what is special about 6.1.0.

- **Release 6.1.1, not 6.1.0.** Master is `6.1.1+52`, and 6.1.0 never shipped on iOS.
  The app's only change since 6.1.0 is the bottom bar: a pill behind the chosen
  icon, all four words one size, and slightly taller (70, was 64). Wherever this
  page says 6.1.0, the same steps, store text and `release_notes_6.1.0_ios.txt`
  are right for 6.1.1.
- **Take the iPhone and iPad pictures from 6.1.1.** The Android store pictures
  still show the older bar.
- Version: `6.1.1+52` in `pubspec.yaml`. iOS takes both numbers from there. If
  App Store Connect already has build 51, raise only the number after `+`.
- App: `com.pranta.theaccountant`, App Store id 6794265000.
- Android 6.1.0 (build 51) has been live since 2026-12-30. 6.1.1 (build 52) was sent
  for review the same day. The backend they need (AI answers in 15 languages) is
  already live.
- iPhone users come from 5.2.1 or earlier, so they get 6.0.0 and 6.1.0 together.

## Where everything stands (2026-12-30)

| Part | State |
|---|---|
| Code, 6.1.1+52 | On master. All tests pass and `dart analyze` is clean, on Windows |
| Google Play | 6.1.0 is live with text and pictures in 15 languages. 6.1.1 is in review and goes live by itself when approved |
| Backend | Live, nothing to deploy for iOS |
| Website | New design and iPhone pictures are on master in the backend repo. Shows once the owner deploys, see [`WEBSITE_REFRESH.md`](WEBSITE_REFRESH.md) |
| Text for the App Store | In App Store Connect on 6.1.1, twelve languages |
| iPhone and iPad pictures, previews, header, search picture | The same, in `app_store_screenshots/` |
| iOS build | 6.1.1 (52), uploaded by the owner, sent for review on 2026-12-30. Goes live by itself when approved |

If a bug turns up on the Mac, fix it on master as usual, but tell the owner:
Android already has build 52, so a fix in shared Dart code also needs a new
Android build.

## What is new for iOS

| Change | Where |
|---|---|
| Alpine violet design, light and dark, new app icon | `lib/core/themes`, `Assets.xcassets` |
| Native animated splash with a tagline per language | `ios/Runner/AlpineSplash.swift`, `AppDelegate.swift` |
| Five new languages: Arabic, Spanish, Indonesian, Italian, Thai (15 in all) | `lib/l10n/app_*.arb` |
| iOS is told about all 15 languages. This also adds Language to the app's page in iOS Settings, and the App Store page lists them | `CFBundleLocalizations` in `Info.plist` |
| Floating tab bar, hold + for quick add, tap the open tab to scroll up | `lib/features/dashboard` |
| Budget alerts once per limit, after a save and in the background | `lib/features/budgets/services/budget_alerts.dart` |
| Wallets under Net worth and More, Transactions as the second tab again | `lib/features/dashboard`, `lib/features/settings` |
| Minus and plus signs, clocks and long words right in every language, Arabic and Persian included | `signMark` in `currency_formatter.dart`, `notification_tile.dart` |
| A long balance stays clear of the sun and moon | `HeroFigure` in `lib/shared/widgets/sunrise/cards.dart` |
| AI answers in the app's language (the server is live since 2026-12-30) | `finance_context_builder.dart`, backend `AiPrompts.cs` |

## Steps

1. `git pull`, then `flutter pub get`, `dart run build_runner build`,
   `cd ios && pod install --repo-update && cd ..`. The `.env` file is not in git;
   ask the owner if it is missing.
2. `flutter analyze` and `flutter test`.
3. **Run it on a simulator.** On Apple Silicon use `tools/simulator_mode.sh on`
   first and `off` afterwards. It rewrites `pubspec.yaml` and `ocr_service.dart`,
   so never build the release while it is on: `git status` must be clean.
4. Go through the checks below.
5. **Screenshots:** the Mac section of [`SCREENSHOTS.md`](SCREENSHOTS.md), twelve
   languages. The App Store still has the old orange images. Show the owner.
6. `flutter build ipa --release`, then upload with Xcode Organizer or Transporter.
   The owner signs in; never type a password for them.
7. **App Store Connect text**, below. Then stop: the owner decides when to submit,
   unless they ask for it in that session.

## Check on iPhone and iPad

- [ ] Splash plays once, in light and dark, with the right tagline. No white flash.
- [ ] The tab bar clears the home indicator, and the last row of every tab can be
      scrolled above it. Try a small iPhone, a large one and an iPad, both ways up.
- [ ] Hold + opens the quick-add menu; VoiceOver reads the tabs.
- [ ] Tab bar (new in 6.1.1): the pill glides behind the icon on each tab, "Transactions"
      is as big as the other words, and nothing is cut off with larger text.
- [ ] **Arabic and Persian:** the layout is mirrored, arrows point the right way,
      numbers and money read correctly.
- [ ] **A long balance** (Persian or Indonesian, in the dark) does not touch the moon,
      on Today and on the monthly summary.
- [ ] Notification times follow the 24-hour setting, and the time picker is not
      mirrored in Arabic.
- [ ] **Thai:** tone marks are not cut off at the top of titles and buttons.
- [ ] German, Spanish and Italian: no cut-off buttons or tab names.
- [ ] iOS Settings > The Accountant > Language lists the languages, and changing it
      changes the app when Regional settings is on the system language.
- [ ] A budget passing its limit gives one notification. iOS decides when background
      work runs, so test the one after saving a transaction.
- [ ] The coach answers in Spanish when the app is in Spanish.
- [ ] Voice entry listens in the app's language, if iOS has that voice installed.
- [ ] Google sign-in, Apple sign-in, a sandbox purchase and Restore Purchases.
- [ ] Receipt scanning on a real iPhone (not possible in the simulator).

## App Store Connect

Follow section 4 of [`STORE_LISTING_AND_PRIVACY.md`](STORE_LISTING_AND_PRIVACY.md).
Files are in `docs/store_listing/`:

| Field | From |
|---|---|
| Name (30), Description (4000) | `<locale>.json`: `title`, `full` |
| Subtitle (30), Keywords (100) | `ios_keywords.json` |
| Promotional text (170) | `<locale>.json`: `short` |
| What's New | `release_notes_6.1.0_ios.txt` (not the Google Play file; it has the new look too) |

- **Twelve languages:** English, Bangla, Hindi, German, French, Portuguese
  (Portugal), Malay, and new: Arabic, Spanish (Spain), Indonesian, Italian, Thai.
  Persian, Swahili and Amharic are not offered.
- Do not use the 6.0.0 notes: they say Wallets has its own tab, and it no longer has.
- The description must not name Google Play or Android; Apple rejects that.
- Read each field back after saving, and check the language selector before typing.
- Re-check App Privacy against section 3 of the same guide.

## Decided by the owner: do not "fix" these

- A tap on + opens Add straight away. The quick-add menu is on **hold** only.
- The category picker shows **all** categories, for expenses and income alike.
- No new gestures, menus or flows without asking first.
- Never tick or choose an "AI-generated" label for store pictures.

## Not in this release

- Unity and Liftoff ads: the iOS adapters are not in the app. See `AD_MEDIATION.md`.
- The stray Hebrew listing (see the listing guide) is still there, with English
  text and pictures.

## What the Mac session found

- **A receipt scan crashed in every build without ML Kit's text models inside.**
  Fixed in 6.1.1. Tried on a simulator only; try it on a real iPhone.
- A page header with a second line was cut off in Arabic and Thai. Fixed in shared Dart code,
  so **Android build 52 still has it** and needs a new Android build.
- Age rating is 13+, and the app is no longer sold in China mainland. Both are
  explained in [`STORE_LISTING_AND_PRIVACY.md`](STORE_LISTING_AND_PRIVACY.md).
- **Not tried:** a real iPhone, Google and Apple sign-in, a sandbox purchase,
  Restore Purchases, voice entry, background budget alerts.
