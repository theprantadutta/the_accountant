// Fills the App Store listing in every language, on App Store Connect's own
// pages. It saves drafts only. Sending for review is a separate, asked-for step.
//
// 1. python3 tool/store/asc_pack.py      writes build/store/asc_pack.json
// 2. Open the version page (or App Information) and run this file in the page.
//    It adds a file field called "store pack loader": give it asc_pack.json.
// 3. fill()     writes and saves the page's fields, language by language. A
//               language the app does not have yet is added by choosing it.
//    done()     where it is. Keep the tab in front, or Chrome slows its timers.
// 4. Reload, run this file again, load the pack again, check().
// The name and subtitle are on App Information, the rest on the version page:
// the same calls do whichever fields the page has.
(() => {
  const w = window;
  const wait = (ms) => new Promise((r) => setTimeout(r, ms));
  w.MENU = { en: 'English (U.S.)', 'bn-BD': 'Bangla', 'hi-IN': 'Hindi', 'de-DE': 'German',
    'fr-FR': 'French', 'pt-PT': 'Portuguese (Portugal)', ms: 'Malay', ar: 'Arabic',
    'es-ES': 'Spanish (Spain)', id: 'Indonesian', 'it-IT': 'Italian', th: 'Thai' };
  w.log = [];
  w.job = 'idle';
  document.getElementById('packloader')?.remove();
  const q = document.createElement('input');
  Object.assign(q, { type: 'file', id: 'packloader' });
  q.setAttribute('aria-label', 'store pack loader');
  q.style.cssText = 'position:fixed;bottom:0;left:300px;z-index:9999;background:#fff';
  q.onchange = async () => { w.PACK = JSON.parse(await q.files[0].text()); q.remove(); };
  document.body.append(q);

  const text = (b) => b.innerText.trim().split('\n')[0];
  const buttons = () => [...document.querySelectorAll('button')].filter((b) => b.offsetHeight);
  const known = Object.values(w.MENU).concat('Hebrew');
  const selector = () => buttons().find((b) => b.getAttribute('aria-haspopup') === 'menu' && known.includes(text(b)));
  const save = () => buttons().find((b) => /^Saved?$/.test(text(b)));
  const saved = () => save()?.disabled || (save() && text(save()) === 'Saved');
  const until = async (ok, what, ms = 40000) => {
    for (const end = Date.now() + ms; Date.now() < end; await wait(250)) if (ok()) return;
    throw Error('waited too long for ' + what);
  };
  w.field = (n) => document.querySelector(`textarea[name="${n}"],input[name="${n}"],textarea[id="${n}"],input[id="${n}"]`);
  w.choose = async (l) => {
    if (text(selector()) !== w.MENU[l]) {
      selector().click();
      await until(() => buttons().some((b) => b !== selector() && text(b) === w.MENU[l]), 'the menu');
      buttons().filter((b) => b !== selector() && text(b) === w.MENU[l]).pop().click();
      await until(() => selector() && text(selector()) === w.MENU[l], w.MENU[l]);
    }
    await wait(2500);
  };
  const FIELDS = ['name', 'subtitle', 'promotionalText', 'description', 'whatsNew', 'keywords'];
  const same = (a, b) => a.replace(/\r/g, '').trim() === b.trim();
  w.fill = (languages = Object.keys(w.PACK)) => {
    w.job = 'running';
    (async () => {
      for (const l of languages) for (let again = 0; ; again++) {
        await w.choose(l);
        // A language just added is given the English text while it is saved: look again.
        const wrong = FIELDS.filter((n) => w.field(n) && !same(w.field(n).value, w.PACK[l][n]));
        if (again && !wrong.length) break;
        if (again > 3) throw Error(l + ' does not keep ' + wrong);
        for (const n of FIELDS) {
          const e = w.field(n);
          if (!e || same(e.value, w.PACK[l][n])) continue;
          const P = e.tagName === 'TEXTAREA' ? HTMLTextAreaElement : HTMLInputElement;
          Object.getOwnPropertyDescriptor(P.prototype, 'value').set.call(e, w.PACK[l][n]);
          for (const x of ['input', 'change', 'blur']) e.dispatchEvent(new Event(x, { bubbles: true }));
          await wait(150);
        }
        await wait(700);
        if (text(selector()) !== w.MENU[l]) throw Error('language moved');
        if (!saved()) {
          save().click();
          await until(saved, 'saving ' + l);
          await wait(1500);
        }
        if (!again) w.log.push(l + ' saved');
      }
      w.job = 'finished';
    })().catch((e) => { w.job = 'stopped: ' + e.message; });
    return 'started';
  };
  w.check = () => {
    w.job = 'checking';
    w.log = [];
    (async () => {
      for (const l of Object.keys(w.PACK)) {
        await w.choose(l);
        const has = FIELDS.filter((n) => w.field(n));
        const bad = has.filter((n) => !same(w.field(n).value, w.PACK[l][n]));
        w.log.push(`${l}: ${bad.length ? 'WRONG ' + bad : 'right, ' + has.length + ' fields'}`);
      }
      w.job = 'finished';
    })().catch((e) => { w.job = 'stopped: ' + e.message; });
    return 'started';
  };
  w.done = () => w.job + ' | ' + w.log.join(' | ');
})();
