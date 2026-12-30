# Store screenshots

Every store image is made by three commands, in all fifteen languages, each with
its own currency, names and everyday purchases. Nothing is drawn by hand.

| Step | What it does |
| --- | --- |
| `capture.py build` | Builds the app with `tool/screenshots/app/main.dart` instead of `lib/main.dart`: the real screens over an in-memory database. No account, no server, no real data. |
| `capture.py shoot` | Fills it from `tool/screenshots/locales/<language>.json`, opens each screen and photographs it into `build/screenshots/<kind>/<language>/`. |
| `render.py` | Puts those captures in a device frame over the Alpine range, with the headline, using headless Chrome. |

You need Flutter, Python 3 with Pillow (`pip install pillow`), Google Chrome,
and the internet the first time (fonts for Bangla, Hindi, Persian, Arabic, Amharic and Thai).

**When to run it:** between the 20th and the 28th of a month, so the month has
enough in it to look lived in, and in the daytime for "Good morning/afternoon".
The status bar shows the current hour and :41, so it agrees with the greeting.

## What comes out

| Folder | Content | Size |
| --- | --- | --- |
| `play_store_screenshots/<locale>/phone/` | Google Play, phone | 1080×1920 |
| `play_store_screenshots/<locale>/tablet/` | Google Play, use for both the 7-inch and 10-inch slots | 1440×2560 |
| `play_store_screenshots/<locale>/feature-graphic.png` | Google Play banner | 1024×500 |
| `app_store_screenshots/<locale>/iphone/` | App Store, iPhone | 1206×2622 |
| `app_store_screenshots/<locale>/ipad/` | App Store, 13-inch iPad | 2064×2752 |
| `app_store_screenshots/<locale>/product-page-header.png` | App Store, header of the product page | 3840×1646 |
| `app_store_screenshots/<locale>/search-results.jpg` | App Store, picture in the search results | 3840×2560 |
| `app_store_screenshots/<locale>/{iphone,ipad}/app-preview.mp4` | App Store, app preview, about 30 s | 886×1920, 1200×1600 |
| `screenshots/`, `tablet_screenshots/`, `ios_screenshots/`, `ipad_screenshots/` | Plain English captures, no frame. The README shows the first. | device |

The eight pages, in order: overview, AI coach, add, stats, budgets, accounts,
encrypted, day and night.

## Android (Windows, Mac or Linux)

```bash
python tool/screenshots/capture.py build android
python tool/screenshots/capture.py shoot phone  --device RR8W901JDRL   # Galaxy A24
python tool/screenshots/capture.py shoot tablet --device R83X309RLNR   # Galaxy Tab A9+
python tool/screenshots/render.py phone tablet feature
```

- The two `shoot` commands can run at the same time.
- It installs as `com.pranta.theaccountant.screenshots`, beside the real app,
  which is never touched. Remove it with
  `adb -s <device> uninstall com.pranta.theaccountant.screenshots`.
- **Never use the realme (`L7LFQWPBTWJNLZCI`).** It is the owner's own phone.
- The tablet is drawn at 1600×2560 while it is captured and put back after. If a
  run is killed, put it back yourself: `adb shell wm size reset` and
  `adb shell wm density reset`.
- Message banners are switched off while it captures and put back after. If a
  run is killed: `adb shell settings put global heads_up_notifications_enabled 1`.
- The phone draws its own tidy status bar, because Android's demo mode has no
  effect on Samsung.

## iPhone and iPad (Mac only)

> Run on a Mac on 30 Dec 2026 for 6.1.1, all twelve languages.

1. **Start clean.** `git status` must show nothing in `pubspec.yaml` or
   `lib/features/ai/services/ocr_service.dart`; the next step rewrites them.
2. **Apple Silicon only:** `tools/simulator_mode.sh on`. ML Kit has no simulator
   build, so this swaps receipt scanning for a stub.
3. **Pick simulators of the right size.** `xcrun simctl list devices available`.
   iPhone 17 Pro captures 1206×2622, iPad Pro 13-inch 2064×2752. Create one in
   Xcode (Window › Devices and Simulators) if it is missing. Better: make two of
   your own with `xcrun simctl create`, and delete them afterwards. A simulator
   somebody has used brings its own banners and settings into the pictures.
4. **Build, capture, render:**

   ```bash
   python3 -m pip install pillow
   python3 tool/screenshots/capture.py build ios
   python3 tool/screenshots/capture.py shoot iphone --device "iPhone 17 Pro" --languages en
   # Look at build/screenshots/iphone/en before doing the rest.
   python3 tool/screenshots/capture.py shoot iphone --device "iPhone 17 Pro" --languages en bn hi de fr pt ms ar es id it th
   python3 tool/screenshots/capture.py shoot ipad --device "iPad Pro 13-inch (M5)" --languages en bn hi de fr pt ms ar es id it th
   python3 tool/screenshots/render.py iphone ipad --languages en bn hi de fr pt ms ar es id it th
   ```

   The App Store has no Persian, Swahili or Amharic, hence twelve languages. One
   simulator at a time: they share the Mac's port 8917.
5. **Undo simulator mode:** `tools/simulator_mode.sh off`, then check that
   `git status` lists only images.
6. **App previews** (the videos), with the same staged app, before step 5:

   ```bash
   python3 tool/screenshots/preview.py --help
   ```

   It films each scene, then `cut` joins them at the size Apple takes.
   **Film with nothing else running.** On a Mac with 8 GB, a render or a test run
   at the same time makes the films jerky and several times slower.
7. **Look at every image** (see below), commit, push. Show the owner before
   uploading anything to App Store Connect.

The iPad's status bar shows the weekday. `simctl status_bar --time` with a full
date sets it, but only in a call of its own after the battery and Wi-Fi ones;
together with them the weekday is wrong.

If the app does not come up, run
`flutter run -t tool/screenshots/app/main.dart -d "iPhone 17 Pro"` and read the
log; it prints `screenshots: ready on 8917` when it is listening. The simulator
shares the Mac's network, so `curl -d @tool/screenshots/locales/en.json
localhost:8917/seed` and then `curl "localhost:8917/show?scene=home&dark=0"`
drive it by hand.

## Changing things

- **Words, names, currency:** `locales/<language>.json`. `scale` turns the shared
  story (in dollars) into local money and `round` is the smallest step prices
  come in. `{food}`, `{groceriesLeft}` and the like are filled in from the seeded
  data, so what the coach says is always arithmetically true.
- **The month itself:** `_month` and `_budgets` in `app/seed.dart`.
- **Pages, order, colours, sizes:** the tables at the top of `render.py`; the
  drawing is in `page.html`.
- **A new screen:** add a case to `show()` in `app/main.dart` and a line to
  `SCENES` in `capture.py`.

## Check before you upload

- No English left in another language, and no text cut off. Persian reads right
  to left. (The app names its built-in categories in English; the language files
  rename them, as a user would.)
- The amounts use the right symbol and look like local prices.
- Claims stay true: "not even we can open it" only holds with a passphrase, so
  the line must say so. No prices, ratings, awards or "best".
- Do not tick Play's "AI-generated" label.
- Uploading changes the public listing. Ask the owner first.
