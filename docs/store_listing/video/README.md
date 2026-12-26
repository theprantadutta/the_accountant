# Promo video

- `the-accountant-promo-landscape.mp4`: 1920×1080, 60 fps, about 45 seconds, in light mode, with one short look at dark mode. Upload it to YouTube and put the `youtube.com/watch?v=` link (not `/shorts/`) in Play Console > Store listings > Default listing > Video, in every language.
- `youtube-thumbnail-1280x720.png`: the YouTube thumbnail.

## Music credit (required)

"Wholesome" by Kevin MacLeod (incompetech.com), licensed under Creative Commons: By Attribution 4.0 (https://creativecommons.org/licenses/by/4.0/).

Put this line in the YouTube description:

```
Music: "Wholesome" by Kevin MacLeod (incompetech.com), licensed under CC BY 4.0
```

## Making it again

The phone in the video is the real app, filmed on a real phone. It runs over the invented data the store screenshots use (`docs/SCREENSHOTS.md`), so no account and no server are involved. Recordings and frames go to `build/promo/` and are not committed.

1. Music: save https://incompetech.com/music/royalty-free/mp3-royaltyfree/Wholesome.mp3 as `tools/wholesome.mp3` here.
2. Build the staged app and film it. It works by itself; leave the phone alone for about two minutes.
   ```bash
   python tool/screenshots/capture.py build android
   python tool/promo/record.py --device RR8W901JDRL
   ```
3. Look at a few moments (they land in `build/promo/look/`), then draw the whole thing:
   ```bash
   node tool/promo/render.mjs --at 1.5,5,9
   node tool/promo/render.mjs
   ```

| To change | Edit |
| --- | --- |
| Words, order, length, which part of a recording plays | `tool/promo/story.js` |
| What the app does in a recording | `play()` in `tool/screenshots/app/main.dart`, then build and film again |
| The scenery, the phone's moves, the opening and closing | `tool/promo/film.html` |

The words follow the same rules as the store text: see section 2 of `docs/STORE_LISTING_AND_PRIVACY.md`. The closing uses the English phone captures in `build/screenshots/phone/en/`, so run `capture.py shoot phone --languages en` first if they are missing.

After a small fix, `node tool/promo/render.mjs --redo 19,24` draws only those seconds again and joins everything up.

Live on YouTube since 2026-12-26: https://www.youtube.com/watch?v=RpjTeJmbK_I (used in the Play listing;
the other languages follow the English Video field). It replaced 0ujjWaNjngw.
