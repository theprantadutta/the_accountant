// Draws the promo video from film.html and story.js.
//   node tool/promo/render.mjs                whole video
//   node tool/promo/render.mjs --at 1,4.2,9   single frames, to look at
//   node tool/promo/render.mjs --redo 19,24   whole video, drawing only that part anew
// Needs Google Chrome, ffmpeg and Node 22 or later. See docs/store_listing/video/README.md.
import { spawn, execFileSync } from 'node:child_process';
import { mkdirSync, rmSync, writeFileSync, readdirSync, existsSync, mkdtempSync, statSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join, dirname, resolve } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';

const HERE = dirname(fileURLToPath(import.meta.url)), ROOT = resolve(HERE, '../..');
const WORK = join(ROOT, 'build/promo'), VIDEO = join(ROOT, 'docs/store_listing/video');
const CHROME = [process.env.CHROME, 'C:/Program Files/Google/Chrome/Application/chrome.exe',
  '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome', '/usr/bin/google-chrome'].find(c => c && existsSync(c));
const FPS = 60, WORKERS = 4;
const at = process.argv.indexOf('--at');
const redo = process.argv.includes('--redo') ? process.argv[process.argv.indexOf('--redo') + 1].split(',').map(s => Math.round(s * FPS)) : null;
const wanted = at > 0 ? process.argv[at + 1].split(',').map(Number) : null;

async function browser() {
  const profile = mkdtempSync(join(tmpdir(), 'promo-'));
  const chrome = spawn(CHROME, ['--headless=new', '--remote-debugging-port=0', `--user-data-dir=${profile}`,
    '--allow-file-access-from-files', '--hide-scrollbars', '--force-device-scale-factor=1', '--window-size=1920,1080', 'about:blank']);
  const url = await new Promise((ok, no) => {
    let said = '';
    chrome.stderr.on('data', d => { said += d; const m = said.match(/ws:\/\/\S+/); if (m) ok(m[0]) });
    chrome.on('exit', () => no(new Error(said)));
  });
  const pages = await (await fetch(url.replace(/^ws(:\/\/[^/]+).*/, 'http$1/json'))).json();
  const socket = new WebSocket(pages.find(p => p.type === 'page').webSocketDebuggerUrl);
  await new Promise(r => socket.onopen = r);
  let id = 0;
  const waiting = new Map();
  socket.onmessage = m => { const r = JSON.parse(m.data); if (r.id) { waiting.get(r.id)(r); waiting.delete(r.id) } };
  const send = (method, params = {}) => new Promise(r => { waiting.set(++id, r); socket.send(JSON.stringify({ id, method, params })) });
  const run = async expression => {
    const { result } = await send('Runtime.evaluate', { expression, awaitPromise: true, returnByValue: true });
    if (result.exceptionDetails) throw new Error(result.exceptionDetails.exception?.description ?? 'page error');
    return result.result.value;
  };
  await send('Emulation.setDeviceMetricsOverride', { width: 1920, height: 1080, deviceScaleFactor: 1, mobile: false });
  await send('Page.navigate', { url: pathToFileURL(join(HERE, 'film.html')).href });
  let length;
  for (let i = 0; i < 100 && !length; i++) { await new Promise(r => setTimeout(r, 200)); length = await run('window.READY || 0') }
  if (!length) throw new Error('film.html did not load');
  return {
    length,
    music: () => run('STORY.MUSIC'),
    async photograph(t, file) {
      await run(`seek(${t})`);
      const { result } = await send('Page.captureScreenshot', { format: 'jpeg', quality: 96, optimizeForSpeed: true });
      writeFileSync(file, Buffer.from(result.data, 'base64'));
    },
    async close() {
      chrome.removeAllListeners('exit');
      const over = new Promise(r => chrome.on('exit', r));
      await send('Browser.close').catch(() => {}); await over;
      try { rmSync(profile, { recursive: true, force: true, maxRetries: 5 }) } catch {}
    },
  };
}

// The recordings, a picture a frame.
for (const f of readdirSync(WORK).filter(f => /^\w+\.mp4$/.test(f))) {
  const folder = join(WORK, f.slice(0, -4)), from = statSync(join(WORK, f)).mtimeMs;
  if (existsSync(join(folder, '00001.jpg')) && statSync(join(folder, '00001.jpg')).mtimeMs > from) continue;
  rmSync(folder, { recursive: true, force: true }); mkdirSync(folder);
  execFileSync('ffmpeg', ['-y', '-loglevel', 'error', '-i', join(WORK, f), '-vf', `fps=${FPS},scale=760:-2:flags=lanczos`, '-q:v', '2', join(folder, '%05d.jpg')]);
}

const crew = await Promise.all(Array.from({ length: wanted ? 1 : WORKERS }, browser));
const { length } = crew[0];
if (wanted) {
  mkdirSync(join(WORK, 'look'), { recursive: true });
  for (const t of wanted) await crew[0].photograph(t, join(WORK, 'look', `${t.toFixed(2).padStart(5, '0')}.jpg`));
  console.log(`length ${length.toFixed(2)} s`);
} else {
  const frames = join(WORK, 'frames'), total = Math.round(length * FPS);
  if (!redo) rmSync(frames, { recursive: true, force: true });
  mkdirSync(frames, { recursive: true });
  const stop = Math.min(total, redo ? redo[1] : total);
  let next = redo ? redo[0] : 0;
  await Promise.all(crew.map(async b => {
    for (let i; (i = next++) < stop;) {
      await b.photograph(i / FPS, join(frames, `${String(i).padStart(5, '0')}.jpg`));
      if (i % 500 === 0) console.log(`${i}/${total}`);
    }
  }));
  mkdirSync(VIDEO, { recursive: true });
  execFileSync('ffmpeg', ['-y', '-loglevel', 'error', '-framerate', FPS, '-i', join(frames, '%05d.jpg'),
    '-ss', await crew[0].music(), '-i', join(VIDEO, 'tools/wholesome.mp3'), '-t', length.toFixed(3),
    '-af', `volume=0.8,afade=in:st=0:d=0.5,afade=out:st=${(length - 2).toFixed(2)}:d=2`,
    '-vf', 'scale=out_color_matrix=bt709:out_range=tv,format=yuv420p', '-colorspace', 'bt709', '-color_primaries', 'bt709', '-color_trc', 'bt709',
    '-c:v', 'libx264', '-preset', 'slow', '-crf', '17', '-c:a', 'aac', '-b:a', '192k', '-movflags', '+faststart',
    join(VIDEO, 'the-accountant-promo-landscape.mp4')].map(String), { stdio: 'inherit' });
  // The closing makes the thumbnail.
  execFileSync('ffmpeg', ['-y', '-loglevel', 'error', '-i', join(frames, `${String(total - 60).padStart(5, '0')}.jpg`),
    '-vf', 'scale=1280:720:flags=lanczos', '-update', '1', join(VIDEO, 'youtube-thumbnail-1280x720.png')]);
  console.log(`done, ${length.toFixed(2)} s`);
}
await Promise.all(crew.map(b => b.close()));
