// Puts the App Store's pictures and previews on the version page in App Store
// Connect, every language, one file at a time. Saves drafts only.
//
// 1. python3 tool/store/asc_pack.py pictures     writes build/store/up*.bin,
//    bundles small enough for the browser tool.
// 2. Run asc_listing.js and then this file in the version page. Hand every
//    bundle to the field called "picture loader"; loaded() counts the files.
// 3. place('iphone')   then 'ipad', 'header', 'search'. shown() says where it
//    is. What a language already has of its own is removed first.
// 4. Reload, run both files again and list(kind): the names that are there.
(() => {
  const w = window;
  const wait = (ms) => new Promise((r) => setTimeout(r, ms));
  w.F = w.F || {};
  w.now = 'idle';
  w.steps = [];
  w.unpack = async (f) => {
    const b = await f.arrayBuffer();
    let at = 4 + new DataView(b).getUint32(0, true);
    for (const [long, size] of JSON.parse(new TextDecoder().decode(b.slice(4, at)))) {
      const name = long.split('--').pop();
      const type = { jpg: 'image/jpeg', png: 'image/png', mp4: 'video/mp4' }[name.split('.').pop()];
      w.F[long] = new File([b.slice(at, at + size)], name, { type });
      at += size;
    }
  };
  if (!document.getElementById('pictureloader')) {
    const q = document.createElement('input');
    Object.assign(q, { type: 'file', multiple: true, id: 'pictureloader' });
    q.setAttribute('aria-label', 'picture loader');
    q.style.cssText = 'position:fixed;bottom:0;left:700px;z-index:9999;background:#fff';
    q.onchange = async () => {
      for (const f of [...q.files]) await w.unpack(f);
    };
    document.body.append(q);
  }
  w.loaded = () => Object.keys(w.F).length;

  const seen = (e) => e && e.offsetHeight;
  const tab = (words) => [...document.querySelectorAll('[role=tab]')].find((t) => seen(t) && words.test(t.innerText));
  const buttons = (within = document) => [...within.querySelectorAll('button')].filter(seen);
  const panel = () => [...document.querySelectorAll('[role=tabpanel]')].filter(seen).pop();
  // How many this language has of its own. What it borrows from English is on
  // show as well, but the page does not count it.
  const own = () => [...panel().parentElement.innerText.matchAll(/(\d+) of \d+ (App Previews?|App Screenshots?|Header Asset|Search Results Asset)/g)]
    .reduce((sum, m) => sum + +m[1], 0);
  // An upload that broke on the way is counted too, as a red box without a picture.
  // Not the preview in front: that is a grey cloud for up to an hour while Apple works on it.
  const broken = () => [...panel().querySelectorAll('[data-testid^="asset-"]')]
    .slice(/[1-3] of 3 App Preview/.test(panel().parentElement.innerText) ? 1 : 0).filter((e) => !e.querySelector('img')).length;
  const busy = () => /Uploading|Processing(\.\.\.|…)|Preparing/.test(panel().parentElement.innerText) ||
    !!panel().querySelector('[role=progressbar]');
  const until = async (ok, what, ms) => {
    for (const end = Date.now() + ms; Date.now() < end; await wait(300)) if (ok()) return;
    throw Error('waited too long for ' + what);
  };
  const open = async (kind) => {
    const store = kind === 'iphone' || kind === 'ipad';
    tab(store ? /^App Previews and Screenshots/ : /^Header and Search Results/).click();
    await wait(1200);
    tab({ iphone: /Dynamic Island/, ipad: /^iPad/, header: /^Header$/, search: /^Search Results$/ }[kind]).click();
    await wait(1800);
  };
  const removeAll = async () => {
    const button = buttons(panel().parentElement).find((b) => /^Remove( All)?$/.test(b.innerText.trim()) && !b.disabled);
    button.click();
    await wait(1500);
    const sure = buttons().filter((b) => b !== button && /^(Remove|Remove All|Delete|Delete All)$/.test(b.innerText.trim()) &&
      !panel().parentElement.contains(b)).pop();
    if (sure) sure.click();
    await until(() => !own(), 'the old ones to go', 60000);
    await wait(1500);
  };
  const files = (kind, l) => {
    const start = `${l === 'en' || l === 'he' ? 'en-US' : l}--${kind}--`;
    return Object.keys(w.F).filter((n) => n.startsWith(start)).sort((a, b) => b.endsWith('mp4') - a.endsWith('mp4') || (a < b ? -1 : 1));
  };
  const one = async (kind, l, names, wanted) => {
    await w.choose(l);
    await open(kind);
    if (/error loading your assets/.test(panel().parentElement.innerText)) throw Error('Apple did not load the pictures');
    if (own()) await removeAll();
    for (const [i, n] of names.entries()) {
      const field = () => [...document.querySelectorAll('input[type=file][accept]')].find((e) => /\.png/.test(e.accept));
      await until(() => wanted() && field(), 'the upload field', 60000);
      const input = field();
      const t = new DataTransfer();
      t.items.add(w.F[n]);
      input.files = t.files;
      input.dispatchEvent(new Event('change', { bubbles: true }));
      await until(() => own() > i && !busy(), n, 180000);
      await wait(600);
      // It says once that other sizes and languages borrow these.
      const told = [...document.querySelectorAll('[role=dialog]')].filter(seen).pop();
      if (/Screenshots, and Localizations/.test(told?.innerText)) buttons(told).find((x) => x.innerText.trim() === 'OK').click();
    }
    await until(() => !broken(), 'a picture that broke on the way', 120000);
  };
  w.place = (kind, languages = Object.keys(w.MENU)) => {
    w.now = 'running';
    const run = w.run = Date.now(); // a newer run ends an older one
    (async () => {
      for (const l of languages) {
        const names = files(kind, l);
        if (!names.length) throw Error('nothing loaded for ' + l);
        // A slow upload now and then: start that language again, twice at most.
        for (let go = 1; ; go++) {
          try {
            await one(kind, l, names, () => run === w.run);
            break;
          } catch (e) {
            if (run !== w.run || go === 3) throw e;
            w.steps.push(`${l} ${kind}: again (${e.message})`);
            await wait(5000);
            await w.choose(Object.keys(w.MENU).find((other) => other !== l)); // loads it afresh
          }
        }
        w.steps.push(`${l} ${kind}: ${own()}`);
      }
      w.now = 'finished';
    })().catch((e) => { if (run === w.run) w.now = 'stopped: ' + e.message; });
    return 'started';
  };
  w.list = (kind, languages = Object.keys(w.MENU)) => {
    w.now = 'running';
    w.steps = [];
    (async () => {
      for (const l of languages) {
        await w.choose(l);
        await open(kind);
        for (let i = 0; i < 20 && broken(); i++) await wait(500);
        w.steps.push(`${l} ${own()}${broken() ? `, ${broken()} BROKEN` : ''}: ` + [...panel().querySelectorAll('[data-testid^="asset-"]')].map((e) => (e.querySelector('[aria-label]')?.getAttribute('aria-label') || '?')
          .replace(/^(App )?(Screenshot|Preview) /, '').replace(/\.\w+$/, '')).join(','));
      }
      w.now = 'finished';
    })().catch((e) => { w.now = 'stopped: ' + e.message; });
    return 'started';
  };
  w.shown = () => w.now + ' | ' + w.steps.join(' | ');
})();
