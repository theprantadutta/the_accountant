# Translating The Accountant (a personal money app)

Work only in `build/l10n/<lang>/` (create it). Don't edit anything else in the repo, run flutter, use git, or touch any phone. The checker writes the ARB for you.

## 1. App strings
`build/l10n/src/part1.json` … `part6.json` hold every string (key -> English). Keys starting with `//` describe the key after them; don't output those. Read each part in full and write `build/l10n/<lang>/part<N>.json` with the same keys, translated by you directly (no scripts or services that machine-translate). Write big files in two or three pieces if needed.

- Sound like a good native money app: short, warm, plain, natural. Translate meaning, not words. Never stiff or literal.
- Address the user the way popular finance apps in that language do (see your language's notes) and keep it the same everywhere.
- One word per idea across the whole app: wallet, account, category, budget, goal, transaction, transfer, lend/borrow, subscription, plan, net worth, backup, sync, passphrase, coach. Decide them first and note them in `<lang>/glossary.md`.
- Buttons, tabs and short labels must be SHORT (about the length of the English). Tabs (navToday, navTransactions, navStats, navMore, navAdd) should be one short word.
- Keep placeholders `{like_this}` exactly. In ICU `{count, plural, =1{…} other{…}}` / `select` translate only the text inside branches; keep selectors, use the plural categories your language needs (always `other`). Keep newline count, markdown `**`, URLs, and emoji.
- Don't translate: The Accountant, Google, Google Drive, Google Play, App Store, Apple, Face ID, PDF, CSV, AI (use your language's usual form of AI), currency codes, EMI/DPS/FDR/SIP/Sanchayapatra style product names (add a natural gloss only where English explains them). `@@locale` becomes your code.
- "Mark collected" is a button that records that a lent loan was paid back.
- Straight apostrophes inside ICU strings can act as escapes: prefer ’ .

Run `python tool/l10n/check.py <lang>` until it reports 0 problems and "WROTE arb". Shorten what it lists under LONG where you sensibly can.

## 2. Store listing: `<lang>/store.json` with keys title, short, full
Source: `docs/store_listing/en.json`. Title max 30 characters, short max 80, full max 4000 (Python len()). Use the title given below exactly. Work the keywords below into `short` and naturally into `full` (normal sentences, no word lists). Every claim must match the English: add none. In YOUR LANGUAGE, list every language the app has, now 15: English, Bangla, Hindi, German, French, Portuguese, Persian, Malay, Swahili, Amharic, Arabic, Spanish, Indonesian, Italian and Thai. Never name another app. Also add `ios_subtitle` (max 30) and `ios_keywords` (max 100 characters, comma separated, no spaces after commas, no words already in the title or subtitle).

## 3. Screenshot words: `<lang>/shots.json`
Same structure as `tool/screenshots/locales/de.json` (look at en.json, and bn.json/fa.json in the same folder too). Natural local first names, plausible local shop/bill names (no real brands). Set app, play, currency, scale, decimals, numberFormat, symbolAfter, dateFormat, round and add.amount sensibly for the country, reading how the other files use them. Captions: `top` and `accent` together make one catchy headline, each very short.

## Finish
Reply with: the glossary in one line per term, anything you were unsure of, and the checker's last output. Nothing else.
