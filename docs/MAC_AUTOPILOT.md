# Mac session on autopilot

How a session on the Mac does a whole iOS release by itself. The owner says
something like "do the iOS release"; follow this from top to bottom.
What is special about the next version is in [`IOS_RELEASE_6.1.0.md`](IOS_RELEASE_6.1.0.md).

## How to work

- **Keep going.** Do every step back to back and report once at the end. Do not
  stop to ask about things this guide answers.
- **Never idle on a slow step.** Run builds and captures in the background and do
  the next independent thing (store text, notes) meanwhile.
- **But film and photograph alone.** An 8 GB Mac that also builds or tests makes
  jerky films and half-drawn pictures.
- **Fix and carry on.** Commit each fix by itself, push to master, no pull
  requests. No co-author lines and no AI names in commit messages.
- **Prove it.** Look at the pictures yourself. Say what you did not check.
- Write what you learn into these guides in the same commit.
- If the owner says stop: stop everything you started, then answer.

### Stop and ask only for these

| When | Why |
|---|---|
| Signing in, passwords, two-factor codes, certificates that need a login | The owner types these |
| New Apple agreements or tax forms | Only the owner can accept |
| Saving text or images on the live App Store listing | Show them first, then one yes covers the whole list |
| "Submit for Review" | Unless they asked for it in this session |
| A price, a product or a privacy answer would change | It is a business decision |

If one of these blocks you, finish everything that does not depend on it first,
then ask for all of them in one message.

## The run

### 1. Get ready
```bash
git pull && git status          # must be clean
flutter --version && xcodebuild -version && xcrun simctl list devices available
ls .env                         # missing? ask the owner, it is not in git
flutter pub get && dart run build_runner build
(cd ios && pod install --repo-update)
python3 -m pip install pillow
```

### 2. Test
```bash
flutter analyze
flutter test test/features/localization_test.dart   # also builds the test assets, once
for i in 0 1 2; do flutter test -j 4 --no-pub --total-shards 3 --shard-index $i > build/test$i.txt 2>&1 & done; wait
tail -n 2 build/test?.txt
```
Skip that first single test and three runs at once spoil each other's assets:
failures about `ink_sparkle.frag` mean exactly that. Delete
`build/unit_test_assets` and start again.

### 3. Seeded app and screenshots
No account, server or real data is needed: the staged app fills itself.
```bash
tools/simulator_mode.sh on      # Apple Silicon only
python3 tool/screenshots/capture.py build ios
python3 tool/screenshots/capture.py shoot iphone --device "iPhone 17 Pro" --languages en
```
Look at `build/screenshots/iphone/en/` before spending time on the rest. Then
follow "iPhone and iPad" in [`SCREENSHOTS.md`](SCREENSHOTS.md) for all twelve
languages, `render.py` and the app previews.

**How the seeding works**
- `tool/screenshots/app/main.dart` is the real app over an empty database in
  memory. `app/seed.dart` puts one believable month in it.
- `tool/screenshots/locales/<language>.json` gives that month its names, shops,
  currency and price level, and the words on the picture.
- The script talks to the app on port 8917: `POST /seed` fills it, `GET
  /show?scene=home&dark=0` opens a screen. The scenes are in `SCENES` in
  `capture.py`.
- The same app is good for **looking at any screen in any language**, light or
  dark, by hand:
  ```bash
  curl --data-binary @tool/screenshots/locales/ar.json localhost:8917/seed
  curl "localhost:8917/show?scene=stats&dark=1"
  xcrun simctl io booted screenshot build/look.png
  ```
- Best between the 20th and 28th, in the daytime, so the month looks lived in.

Look at every language, not a sample: cut-off words, English left behind, wrong
currency, Arabic mirrored, Thai marks not clipped.

### 4. The rest of the checks
"Check on iPhone and iPad" in the release notes file. Use the staged app for
looks, and the normal app (`flutter run`) for the splash, sign-in and
notifications.

### 5. Keywords
```bash
python3 tool/store/keywords.py rank       # where we come up now
python3 tool/store/keywords.py suggest    # what people type
```
Works on any computer. Compare with [`store_listing/KEYWORDS.md`](store_listing/KEYWORDS.md)
and follow "How to choose" there. This is Google Play's data. For Apple, type the
words in the App Store's own search box and read what it offers; where the two
differ, prefer Apple's for `ios_keywords.json`. Do not redo the wording on every
release: give new text at least four weeks first.

### 6. Build and upload
```bash
tools/simulator_mode.sh off && git status   # clean, or the build has no receipt scanning
flutter build ipa --release
```
Check the finished file before handing it over: `tool/checks`. ML Kit's text
models must be inside, or a receipt scan crashes.

**The owner uploads the `.ipa` with Transporter.** Do not upload it yourself;
attach it to the version once it shows up. Processing takes a while; do step 7.

### 7. App Store Connect
"App Store Connect" in the release notes file, by script: see section 4 of
[`STORE_LISTING_AND_PRIVACY.md`](STORE_LISTING_AND_PRIVACY.md). Use the browser;
reload and read each field back after saving. Close the tab when you are done.

**What filling 15 languages in Play Console taught us** (30 Dec 2026). App Store
Connect is a different page, so take the method, not the code:
- **Add the languages first.** Notes and pictures can only go to languages the
  listing already has.
- **One picture at a time, waiting for each.** Several at once land in random
  order. If one hangs, send the same file again.
- **Check the language selector before writing and again before saving.**
- **Set text by script** with the field's native value setter, then `input`,
  `change` and `blur` events. Typing long text by hand loses characters.
- **Keep the tab in front.** Chrome slows a background tab to a crawl.
- **The browser tool sends at most 10 MB a call.** `tool/store/play_pack.py`
  gets round that with packs that the page unpacks; `asc_pack.py` does the same
  for the App Store.
- **The page may refuse `eval`** (Trusted Types). Pass the script through the
  browser's JavaScript tool instead.
- **Prove it after a reload:** compare every text, picture count, order and
  language with the files. `verify` in `tool/store/play_listing.js` does this for Play.
- **Read the full list of changes before sending**, then wait until the site says
  "in review". On Play the quick checks run first and take up to 13 minutes.

**Is Android approved yet?** Play Console > Publishing overview. "Changes in
review" means not yet. Only look; nothing there needs doing for iOS.

### 8. The website
The owner asked for it: the marketing and support pages in the new design, with the
iPhone pictures from step 3. Follow [`WEBSITE_REFRESH.md`](WEBSITE_REFRESH.md). It
does not depend on the build, so it can fill the waiting time in step 6.

### 9. Finish
- Update "Last full update" in [`STORE_LISTING_AND_PRIVACY.md`](STORE_LISTING_AND_PRIVACY.md).
- `git status` clean and pushed; simulator mode off; shut down the simulators you started.
- Report: the version and build, what is uploaded, what you checked and did not,
  and what is left for the owner.

## Related

| For | Read |
|---|---|
| Filling the Play listing by script | top of [`../tool/store/play_listing.js`](../tool/store/play_listing.js) |
| Android and iOS store pictures | [`SCREENSHOTS.md`](SCREENSHOTS.md) |
| Website, marketing and support pages | [`WEBSITE_REFRESH.md`](WEBSITE_REFRESH.md) |
| Promo video | [`store_listing/video/README.md`](store_listing/video/README.md) |
| Store text rules, privacy forms | [`STORE_LISTING_AND_PRIVACY.md`](STORE_LISTING_AND_PRIVACY.md) |
| Another language | [`../tool/l10n/README.md`](../tool/l10n/README.md) |
| Ads on iOS | [`AD_MEDIATION.md`](AD_MEDIATION.md) |
