# Website refresh: for the Mac session

The owner asked for this on 30 Dec 2026: **update <https://theaccountant.pranta.dev>
to the new design, with iPhone pictures.** It is the marketing and support address
in both stores, and it still has the old orange look and old Android pictures.

Do it on the Mac, right after the iPhone screenshots (step 3 of
[`MAC_AUTOPILOT.md`](MAC_AUTOPILOT.md)), because it uses them.

## Where it is

In the **backend repo** (`the-accountant-backend`, next to this one; its own git
repo, branch master). Plain HTML with its CSS inside, no build step.

| Page | File in `src/TheAccountant.Api/wwwroot/` |
|---|---|
| `/` and `/marketing` | `marketing.html` |
| `/support` | `support.html` |
| Pictures | `img/` |
| Search engines | `sitemap.xml`: set both `lastmod` dates to the day you do it |

`Program.cs` serves only what it lists. A picture must be directly in `img/`, with
a name of lowercase letters, digits and dashes, ending in `.webp`, `.png` or
`.jpg`. **Leave `app-ads.txt` alone**: the ad networks read it.

## The design

Alpine violet, light and dark by the visitor's setting. Do not invent colours:

- **Colours:** the `--al-*` and `--sky` values in the backend's
  `dashboard/src/app.css`, which are the app's own. In `marketing.html` they
  replace the values under `:root` and its dark twin, plus `theme-color`.
- **Mountains:** `dashboard/src/lib/components/brand/scene/` draws the app's range
  as SVG, with a sun by day and a moon and stars by night. Copy the drawn SVG into
  the hero and the closing section. Keep text clear of the peaks.
- **Letters:** DM Sans, from `dashboard/`, with its licence. `Program.cs` does not
  serve fonts yet, so add a narrow route like the one for `/img`.
- **Icon:** `icon-96.webp` and `icon-192.png` from the app's current icon.
- Both pages should look like one site. `support.html` has a different, older purple.

## The pictures

Use the plain English iPhone captures from `build/screenshots/iphone/en/` (no
headline on them), in a simple iPhone frame.

| Replace in `img/` | With capture |
|---|---|
| `screen-overview.webp` | `home` |
| `screen-add-expense.webp` | `add` |
| `screen-budgets.webp` | `budgets` |
| `screen-stats.webp` | `stats` |
| `screen-ai-coach.webp` | `coach` |
| `screen-encryption.webp` | `encryption` |
| `og-feature.jpg` (1200×630) | a new share picture: mountains, icon, iPhone, no small text |

- **Give new pictures new names** (`iphone-overview.webp` and so on) and delete the
  old files, so no browser or cache shows an old one.
- About 780 px wide, WebP, under 80 KB each. Correct `width`, `height` and `alt`
  in the HTML, and `og:image:width` and `height`.
- Show `home_dark` to visitors in dark mode, with `<picture>`.
- Take them from 6.1.1 or later: it has the new bottom bar.

## The words

`marketing.html` was written for search: keep its title, headings, questions and
the JSON-LD unless something is no longer true. Known problems:

- "Light, dark & six themes" says "a clean, warm design". It is violet now.
- **`support.html` contradicts the app and `marketing.html`.** It says the free
  version has limits, that data export is Premium, and that sync is only protected
  by HTTPS. Compare each answer with the app's Premium screen and help answers,
  and correct it.
- "Not even we can open it" is true only with a passphrase, so it must say so.
- No ratings, awards, user counts or "best". No made-up numbers.
- Keep both store links, the privacy, terms and refund links, and the support
  email as they are.

## Check, then hand over

1. Open both files through the API in Production mode, or a plain web server, at
   390, 820 and 1440 px, in light and dark. Look at every picture yourself.
2. No sideways scrolling, no console errors, text contrast 4.5 or better,
   keyboard focus visible, `prefers-reduced-motion` respected.
3. Lighthouse: SEO and accessibility at least as good as before you started.
4. Do not start the API from the backend folder with its real `.env`: that is the
   live database.
5. Commit and push the backend to master (no co-author lines, no AI names).
6. **The site changes only when the owner deploys** (`git pull`, then
   `docker compose up -d --build`). Tell them, then check the live pages.
