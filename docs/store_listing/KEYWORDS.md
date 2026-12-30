# Store keywords

What people type into Google Play, checked per country on 2026-12-29. The names,
short and full descriptions in `<locale>.json` use these words.

A suggestion shows that people type something, not how many do. No free tool gave
volumes.

## How to check again
- **Google Play itself** (used here): `python tool/store/keywords.py suggest`
  asks for the suggestions of the store's search box, per language and country,
  and `rank` shows where we come up. The words to try are in
  `tool/store/keywords.json`.
- **AppTweak Keyword Suggest** (apptweak.com, free tools): the same suggestions
  with a page to click. Wait 30 s between searches. It has no Bangladesh, Iran or
  Ethiopia.
- Look at the top apps for a word as well: if they are not money apps, the word
  is wrong. Swahili "matumizi" alone fails this.

## How to choose
1. Try short everyday words first; the suggestions give the longer phrases people
   really type.
2. Open the top apps for a phrase (`rank` prints them). Keep it only if they are
   personal money apps. Drop phrases that bring people looking for a loan, a bank
   or business accounting.
3. The strongest phrase that fits goes in the name, the next two or three in the
   short description, the rest in normal sentences in the full one.
4. iPhone: the subtitle takes the next phrases, and the 100-character keyword
   field single words not already in the name or subtitle.
5. Change the text, note the date and our ranks here, and leave it four weeks.

## Words used
| Listing | In the name | In the descriptions |
|---|---|---|
| en | money manager | daily expense tracker, income and expense, budget planner, debt tracker, net worth |
| bn-BD | খরচের হিসাব | আয় ব্যয় হিসাব, হিসাবের খাতা, দৈনিক হিসাব, পাওনা টাকার হিসাব, মাসিক বাজেট |
| hi-IN | खर्च डायरी | रोज का हिसाब, हिसाब किताब, खर्चा लिखने वाला ऐप, उधार |
| de-DE | haushaltsbuch | einnahmen ausgaben, ausgaben manager, budgetplaner, schulden manager |
| fr-FR | budget mensuel | gestion budget familial, dépenses quotidiennes / mensuelles, finances personnelles |
| pt-PT | gastos diários | despesas mensais, despesas e receitas, finanças pessoais, orçamento pessoal |
| ms | bajet (bulanan) | bajet gaji bulanan, perbelanjaan bulanan, simpan duit, catatan hutang |
| fa | حسابداری شخصی | دخل و خرج روزانه, حساب کتاب شخصی, مدیریت مالی شخصی, بودجه بندی |
| sw | bajeti yangu | matumizi, madeni, akiba. "mikopo" left the short text: it brings people looking for a loan |
| am | ወጪና ገቢ መዝገብ | ገቢና ወጪ, ሂሳብ አያያዝ, በጀት |
| ar | مصاريف وحسابات | المصروفات اليومية, مصروفات البيت, ميزانية المنزل, إدارة الأموال, دفتر الديون |
| es-ES | gastos diarios | control de gastos e ingresos, finanzas personales, presupuesto personal, deudas |
| id | atur uang | catatan keuangan harian / offline, pengeluaran dan pemasukan uang, hutang piutang |
| it-IT | gestione spese | spese giornaliere / mensili, bilancio familiare, finanze personali |
| th | รายรับรายจ่าย | บันทึกรายจ่ายรายวัน, งบประมาณ, หนี้สิน |

## Where we stood on 2026-12-29
Three days after the 26 Dec listing. The app was in the listed results (9 to 50
apps) for one of the words checked: 27th for "ወጪና ገቢ መዝገብ" in Ethiopia. Compare
in four weeks.

Real users then: about 24 devices, in India (5), the USA (3) and other places
with one each, Saudi Arabia and Syria among them.

## Why these five new languages
Arabic has users already and had no listing. Spanish, Indonesian, Italian and
Thai have many real money-app suggestions. Turkish and Vietnamese do too, but the
app's font (DM Sans, as bundled) lacks their letters (ğ ş İ, ạ ế ộ), so words
would be drawn in two fonts. They need a fuller font file first.

Another idea: a Brazilian Portuguese listing. People there type "controle
financeiro pessoal", which the Portugal text does not use.

## Rules
- Name 30 characters, short description 80, full 4000.
- No other app's name, no word lists, no "free" or "best" in the name, nothing untrue.
- **The texts say fifteen languages.** On Google Play they were sent with 6.1.0 on
  30 Dec 2026, and the website has them. On the App Store, paste them only with 6.1.0.
- **Measure the effect** with `keywords.py rank` no sooner than four weeks after
  6.1.0 is approved, and leave the wording alone until then.
