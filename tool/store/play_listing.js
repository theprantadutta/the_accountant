// Fills the Play Console store listing, every language, from play_pack.py's files.
// It only saves drafts. Sending for review stays a separate, asked-for step.
//
// 1. python tool/store/play_pack.py <version>
// 2. Open Store presence > Store listings > Default > edit. New language? Add it
//    first: language chip > Manage languages > tick > Apply.
// 3. Run this file in the page (browser JavaScript tool). It adds a file field
//    called "store pack loader".
// 4. Give that field listing.json, then each packN.bin, one per call.
// 5. go('v610')          fills, uploads and saves; about 2 minutes a language.
//    status()            where it is. Keep the tab in front: Chrome slows
//                        timers in a background tab. After an error, go() resumes.
// 6. Reload the page, run this file again, load listing.json, verify('v610').
// 7. Next > "Don't label assets" > Save. Only then is it in Publishing overview.
//
// Play renames things now and then. The debug-id names below are the first
// place to look when a step stops working.

(() => {
  const w = window;
  const wait = (ms) => new Promise((r) => setTimeout(r, ms));
  w.F = w.F || {};
  w.log = [];
  w.retries = [];
  w.checked = [];
  w.job = 'idle';

  document.getElementById('imgloader')?.remove();
  const q = document.createElement('input');
  q.type = 'file';
  q.id = 'imgloader';
  q.setAttribute('aria-label', 'store pack loader');
  q.style.cssText = 'position:fixed;bottom:0;left:400px;z-index:9';
  q.onchange = async () => {
    for (const f of q.files) {
      if (f.name.endsWith('.json')) {
        w.LT = JSON.parse(await f.text());
        continue;
      }
      const b = await f.arrayBuffer();
      const n = new DataView(b).getUint32(0, true);
      let at = 4 + n;
      for (const [name, size] of JSON.parse(new TextDecoder().decode(b.slice(4, at)))) {
        const type = name.endsWith('png') ? 'image/png' : 'image/jpeg';
        w.F[name] = new File([b.slice(at, at + size)], name, { type });
        at += size;
      }
    }
  };
  document.body.append(q);

  const holders = () =>
    [...document.querySelectorAll('[debug-id$=-holder]')].filter(
      (h) => h.getAttribute('debug-id') !== 'content-holder');
  const holder = (id) => holders().find((h) => h.getAttribute('debug-id') === id);
  const label = (b) => b.getAttribute('aria-label') || '';
  const pictures = (h) =>
    [...h.querySelectorAll('button')].map(label)
      .filter((x) => /^Remove /.test(x)).map((x) => x.slice(7));
  const now = (id) => pictures(holder(id)).join(', ');
  const button = (text) =>
    [...document.querySelectorAll('button')].find((b) => b.innerText.trim() === text);
  const field = (id) =>
    document.querySelector(
      `[debug-id=${id}] input,[debug-id=${id}] textarea,input[debug-id=${id}],textarea[debug-id=${id}]`);
  const lang = () => {
    const chip = [...document.querySelectorAll('button')]
      .map((b) => b.innerText.replace(/arrow_drop_down/, '').trim())
      .find((t) => / – [a-z]{2,3}(-[A-Z]{2})?$/.test(t));
    return chip && chip.split(' – ').pop();
  };
  const names = (v, l, kind) =>
    Object.keys(w.F).filter((n) => n.startsWith(`${v}-${l}-${kind}-`)).sort();

  const setField = (id, value) => {
    const e = field(id);
    const P = e.tagName === 'TEXTAREA' ? HTMLTextAreaElement : HTMLInputElement;
    Object.getOwnPropertyDescriptor(P.prototype, 'value').set.call(e, value);
    for (const x of ['input', 'change', 'blur']) {
      e.dispatchEvent(new Event(x, { bubbles: true }));
    }
    if (e.value !== value) throw new Error(`text ${id}`);
  };

  // One at a time: several at once land in random order. An upload sometimes
  // hangs on "Processing…", so it is sent again.
  const put = async (id, want) => {
    const goal = want.join(', ');
    for (let round = 0; round < 4; round++) {
      if (now(id) === goal) return;
      if (now(id) && !goal.startsWith(now(id))) {
        for (let i = 0; i < 12; i++) {
          const b = [...holder(id).querySelectorAll('button')].find((x) => /^Remove /.test(label(x)));
          if (!b) break;
          b.click();
          await wait(350);
        }
      }
      holder(id).scrollIntoView({ block: 'center' });
      const open = [...holder(id).querySelectorAll('button')]
        .find((b) => /Open asset library/.test(b.innerText));
      if (open && !open.disabled) open.click();
      await wait(1000);
      let stuck = false;
      for (const n of want) {
        if (now(id).includes(n)) continue;
        let input;
        for (let i = 0; i < 60; i++) {
          input = [...document.querySelectorAll('input[type=file]')].find((e) => /png/.test(e.accept));
          if (input && !/Loading\.\.\./.test(document.body.innerText)) break;
          await wait(200);
        }
        const d = new DataTransfer();
        d.items.add(w.F[n]);
        input.files = d.files;
        input.dispatchEvent(new Event('change', { bubbles: true }));
        let landed = false;
        for (let i = 0; i < 125 && !landed; i++) {
          await wait(200);
          landed = now(id).includes(n);
        }
        if (!landed) {
          stuck = true;
          w.retries.push(n);
          break;
        }
      }
      if (!stuck && now(id) === goal) return;
    }
    throw new Error(`gave up ${id}: ${now(id)}`);
  };

  const showTablet = async () => {
    for (const b of document.querySelectorAll('button')) {
      if (/^Show content: Tablet/.test(label(b))) b.click();
    }
    await wait(1500);
  };

  const nextLanguage = async () => {
    const before = lang();
    document.querySelector('[aria-label="Switch to the next language"]').click();
    for (let i = 0; i < 40 && lang() === before; i++) await wait(500);
    if (lang() === before) throw new Error('language did not change');
    await wait(3000);
  };

  const fill = async (v) => {
    const l = lang();
    const t = w.LT[l];
    if (!t) throw new Error(`no text for ${l}`);
    await showTablet();
    setField('app-name-input', t.title);
    setField('short-description-input', t.short);
    setField('full-description-input', t.full);
    // A new language starts without an icon.
    if (!now('icon-holder')) {
      await put('icon-holder', ['icon.png']);
    }
    await put('feature-graphic-holder', [`${v}-${l}-feature.png`]);
    await put('phone-screenshots-holder', names(v, l, 'phone'));
    await put('small-tablet-screenshots-holder', names(v, l, 'tablet'));
    await put('regular-tablet-screenshots-holder', names(v, l, 'tablet'));
    if (lang() !== l) throw new Error('language moved');
    button('Save as draft').click();
    for (let i = 0; i < 60; i++) {
      await wait(500);
      if (button('Save as draft').disabled) {
        w.log.push(l);
        return;
      }
    }
    throw new Error(`${l} did not save`);
  };

  const run = (each, done) => {
    w.job = 'running';
    (async () => {
      try {
        const total = Object.keys(w.LT).length;
        for (;;) {
          if (!done().includes(lang())) await each();
          if (done().length >= total) break;
          await nextLanguage();
        }
        w.job = 'done';
      } catch (e) {
        w.job = `ERROR ${e.message}`;
      }
    })();
    return lang();
  };

  w.go = (v) => run(() => fill(v), () => w.log);
  w.status = () => `${w.job} ${lang()} saved:${w.log} sent again:${w.retries}`;

  // Compares what Google stored with our files. Reload the page before this.
  w.verify = (v) => {
    w.checked = [];
    return run(async () => {
      await showTablet();
      const l = lang();
      const t = w.LT[l];
      const text =
        field('app-name-input').value === t.title &&
        field('short-description-input').value === t.short &&
        field('full-description-input').value === t.full;
      const slots = holders().filter((h) => h.getAttribute('debug-id') !== 'icon-holder').map(pictures);
      w.checked.push({
        l,
        text,
        icon: !!now('icon-holder'),
        counts: slots.map((s) => s.length).join('/'), // 1/8/0/8/8/0/0
        order: slots.every((s) => s.join() === [...s].sort().join()),
        own: slots.flat().every((n) => n.startsWith(`${v}-${l}-`)),
      });
    }, () => w.checked.map((c) => c.l));
  };
})();
'ready';
