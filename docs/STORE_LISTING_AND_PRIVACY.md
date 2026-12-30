# Store listing & privacy labels — how to keep them up to date

Instructions for a future Claude Code session (usually on the Mac, where the
iOS release is built). Read this before touching Google Play Console or
App Store Connect.

Last full update: Google Play **30 Dec 2026** (all 15 languages, text and images, live with 6.1.0; 6.1.1 changed only the release notes). App Store: **30 Dec 2026** (6.1.1 build 52 sent for review: twelve languages, text, pictures and previews; 5.2.6 was live).

---

## 1. Source of truth

The store text lives in `docs/store_listing/<locale>.json`. Each file has three keys:

| Key | Google Play field | Limit | App Store field |
|---|---|---|---|
| `title` | App name | 30 | Name (30) |
| `short` | Short description | 80 | Subtitle is only **30**, so write a separate one |
| `full` | Full description | 4000 | Description (4000) |

Locales: `en`, `bn-BD`, `hi-IN`, `de-DE`, `fr-FR`, `pt-PT`, `ms`, `fa`, `sw`, `am`,
and from 6.1.0 `ar`, `es-ES`, `id`, `it-IT`, `th`. Why these words: `store_listing/KEYWORDS.md`.
These are the same languages the app ships in (`lib/l10n/app_*.arb`).

**Rule:** edit the JSON first, then copy it into the consoles. Never edit only
the console, or the next session overwrites your change from a stale file.
Check limits with Python `len()`, not by eye.

## 2. Every claim must be true in the code

The old listing said "neon/glassmorphic design", "no tracking", "40+
currencies", and "unlimited wallets with Premium". All four were false. Before
changing the text, check each claim against the code:

- **Currencies:** count the ISO list in `lib/core/services/currency_service.dart`. About 161 today, so the text says "160+".
- **Free vs Premium:** `lib/data/models/premium_features.dart`.
  - The free tier has **no caps** on wallets, categories, budgets, goals or payment methods.
  - Google Drive backup and CSV import/export are **free**.
  - Premium adds cloud sync, more AI, PDF reports and 5 themes.
- **Themes:** `lib/core/themes/sunrise/sunrise_accent.dart`. There are 7: Alpine (the default) and Sunrise are free, the other 5 are premium.
- **Prices:** `lib/features/premium/constants/product_ids.dart`. Yearly "save about 44%" is $19.99 vs 12 × $2.99.
- **AI quota:** `lib/features/ai_assistant/models/ai_quota.dart`. 10 free a month, plus rewarded-ad credits.
- **Design:** the default theme is "Alpine": violet mountain scenes, soft cards, and light and dark mode. Never write "neon" or "glassmorphic".
- **Don't claim** "no tracking", "encrypted backups", "priority support" or home-screen widgets. None of these exist.
- **Never** mention Cashew anywhere.

## 3. Google Play Console

App: *The Accountant: Money Manager*. Developer id `7767660740826235740`, app id `4974858725143724828`.

**The whole listing by script (the quick way):** `tool/store/play_pack.py` packs
the text and pictures, `tool/store/play_listing.js` fills, saves and then checks
every language in the open page. The steps are at the top of the `.js` file.
About 2 minutes a language. The upload used the same code before it was tidied
into this file; only its checking half has been run in this form, so watch the
first language.

**A new language:** language chip → **Manage languages** → tick → **Apply**. Do
this *before* the release notes: a release only takes notes for languages the
listing has.

**Store listing by hand:** Grow users → Store presence → Main store listing.
1. Use the language chip at the top, or **Next language**, to switch locale.
2. Paste the title, short and full text for each locale.
3. Click **Save as draft** after each language.
4. After the last one: **Next** → *AI asset declaration* → **Don't label assets** → **Save**. Only then do the changes reach *Publishing overview*.

**Images:** each slot's **Open asset library** opens a side panel. A file put in
that panel's file input attaches to the open slot at once.
- Add screenshots one at a time. Several at once land in random order.
- Give files unique names (`v6-<locale>-phone-01-overview.jpg`). The library is shared by all languages.
- Identical files are merged, so the tablet set can be sent to both tablet slots.
- An upload can hang on "Processing…". Send the same file again.
- Play calls Malay `ms-MY` and Persian `fa-IR`; the repo files are `ms` and `fa`.
- Keep the tab in front while a script uploads. Chrome slows timers in a background tab.
- Skip **Import a file** for the text. It runs the text through AI.

**Keywords:** titles and short texts use phrases people really type. They come from
Google Play's own search suggestions per country (Dec 2026): bn খরচের হিসাব / আয় ব্যয় হিসাব,
hi खर्च डायरी / हिसाब-किताब, de Haushaltsbuch / Ausgaben-Manager, fr budget mensuel / dépenses
quotidiennes, pt gastos diários / despesas mensais, ms bajet / perbelanjaan bulanan,
fa حسابداری شخصی / هزینه‌های روزانه, sw bajeti yangu, am ወጪና ገቢ መዝገብ. On that date
the app was in the listed results only for its own name, so compare against that later.

When scripting the fields, set the values with the native value setter, fire
`input` and `change` events, and check that the language chip shows the
intended locale before writing.

**Data safety:** Policy → App content → Data safety. Current declarations:

| Data type | Collected | Shared | Purpose | Source |
|---|---|---|---|---|
| Name, email, user IDs | yes | – | app functionality, account | Google/Apple sign-in, backend |
| Purchase history, other financial info | yes | – | app functionality | IAP, cloud sync of transactions |
| Approximate location | yes | yes | analytics, advertising | AdMob (IP-derived) |
| App interactions | yes | yes | analytics, advertising | Firebase Analytics, AdMob |
| Other user-generated content | yes (optional) | – | app functionality | AI assistant chat sent to backend |
| Crash logs, diagnostics, other performance | yes | – | (as already declared) | Crashlytics |
| Device or other IDs | yes | yes | app functionality, analytics, advertising | FCM token, Analytics id, ad id |

Not declared, on purpose:
- **Photos:** receipt OCR runs on-device with ML Kit (`lib/features/ai/services/ocr_service.dart`).
- **Audio:** voice entry uses the platform speech recognizer.

Clicking **Save** puts the change into *Publishing overview*. Press **Submit
changes for review** only when the owner asks for it in that session, and read
the list of changes first.

**Releases:** Production track. Bump `version:` in `pubspec.yaml` (minor bump
plus build number), then run `flutter build appbundle --release`. The AAB is
about 140 MB, too big for the browser upload tool, so the user uploads it.

## 4. App Store Connect (iOS)

App id `6794265000`, bundle `com.pranta.theaccountant`.
See also `docs/IOS_APP_STORE_CHECKLIST.md`.

**By script (the quick way):** `tool/store/asc_pack.py` packs the text and the
pictures, `asc_listing.js` fills and checks the text, `asc_pictures.js` puts up
the pictures and previews. The steps are at the top of each file. What it taught us:
- A language you add starts as a **copy of the English text**, and the copy can
  land after you typed. Save, reload, compare, and fill again if needed.
- Wait until **Save** turns grey and dialogs have closed before leaving a page.
  Leaving early loses the change without a word.
- Languages without pictures of their own show English ones, greyed, under
  "Using Existing Assets". The page's "0 of 10" is the honest count.
- **A picture can break on the way and still be counted**: a red box where it
  should be. `list()` says BROKEN; put that language up again.
- The browser tool refuses hard links and takes 10 MB a call, all files together.

**Age rating: 13+** since 30 Dec 2026. The answers alone give 4+, but our Terms
set 13 as the youngest age, so the higher rating is chosen by hand.
*Advertising* is Yes (AdMob rewarded videos).

**China mainland: not sold there**, since 30 Dec 2026, by the owner's decision.
The app, the lifetime purchase and both subscriptions are off there. Selling
there again needs Chinese paperwork, for the AI above all. A new product must be
taken out of China too.

**App Privacy:** Distribution → App Privacy. Changes go live immediately when
you click *Publish* on each data type; no app version is needed. As of
29 Oct 2026 it declares:

- **Linked to the user:**
  - name and email (app functionality)
  - other financial info and purchases (app functionality)
  - user ID (app functionality, analytics, third-party advertising)
  - other user content: the AI chat (app functionality)
- **Not linked to the user:**
  - device ID (app functionality, analytics, third-party advertising)
  - coarse location (app functionality, third-party advertising)
  - product interaction (app functionality, third-party advertising, analytics)
  - advertising data (third-party advertising, analytics)
  - crash data (app functionality)
  - performance data and other diagnostic data (analytics, app functionality)
- **Tracking:** "No" for every type. The app has no App Tracking Transparency prompt (no `NSUserTrackingUsageDescription`), so the advertising ID (IDFA) isn't used.
  - If ATT is ever added, Device ID (and probably Advertising Data) must switch to "used for tracking".

### ✅ Done on iOS for 5.2.1 (4 Nov 2026)

Description, keywords, subtitle, promotional text and six extra localizations
were all set on the 5.2.1 version. For the next version, the same steps are:

1. Paste `docs/store_listing/en.json` → `full` into *Description*.
2. **Subtitle:** max 30 characters, from `docs/store_listing/ios_keywords.json` → `subtitle` (keyword-led since 2026-11-24). Don't reuse `short`; it's too long.
3. **Promotional text:** max 170 characters, editable any time, even without a new version. Use a one-line pitch.
4. **Keywords:** max 100 characters, comma-separated, no spaces. Don't repeat words already in the name. Per locale in `ios_keywords.json` → `keywords`.
5. **Localizations:** Apple offers **12 of our 15**: Arabic, Spanish (Spain),
   Indonesian, Italian and Thai (new in 6.1.0), English, **Bangla**
   (it *is* offered now — the old note here was wrong), Hindi, German, French,
   Portuguese (Portugal) and Malay. **Persian, Swahili and Amharic are not
   offered** — skip them.
   - Per locale: `title` → Name and `ios_keywords.json` → Subtitle (both on **App
     Information**, max 30 each), `full` → Description and the release note →
     What's New (both on the **version** page). `short` also works as the
     promotional text.
   - **Pick the language from the menu by clicking the exact element, and check
     the selector shows the language before typing.** Choosing by screen
     position once landed on *Hebrew* instead of Hindi and created a stray
     Hebrew localization (see the warning below).
   - Fastest way to move 3,000-character text in without typos: `pbcopy` the
     field from the JSON, focus the textarea, then cmd+A, cmd+V.
6. **Screenshots:** they must show the violet Alpine design of
   6.0.0. How every image is made, on Windows and on a Mac, is in
   [`SCREENSHOTS.md`](SCREENSHOTS.md).
   - The Google Play set is in `play_store_screenshots/<locale>/`,
     fifteen languages, each with a banner.
   - The App Store set is in `app_store_screenshots/<locale>/`, twelve languages,
     each with a header, a search picture and two previews.
7. "Submit for Review": leave it to the user **unless they ask for it in that
   session** — they have asked for it directly on several releases.

### ⚠️ A stray **Hebrew** localization exists

Created by accident on 4 Nov 2026 (a language menu click landed one row off).
Its text was overwritten with the **English** listing, so Hebrew-locale users
see exactly what they would have seen without it — harmless, but it should not
be there. App Store Connect's web UI has **no delete-localization control**;
remove it with the App Store Connect API:
`DELETE /v1/appStoreVersionLocalizations/{id}` (and the matching
`appInfoLocalizations` entry).

### Always

- **Wording rule:** never claim "only you can open it" without the passphrase
  condition. Without a passphrase our server holds the key.
- **App Privacy:** re-check it matches the 5.0 encryption (see section above).

## 5. When to redo this

Update the listing **and** both privacy forms whenever:
- a new SDK that sends data off the device is added (check `pubspec.yaml`: analytics, ads, crash, attribution and so on);
- a feature starts sending something new to the backend;
- free/premium limits, prices, the theme count or the language list change;
- a headline feature ships, so add it to the description.
