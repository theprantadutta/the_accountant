// The promo video's script. film.html draws it; render.mjs photographs it.
//
// The music is "Wholesome": 128 beats a minute, a new phrase every BAR seconds.
// Scenes last whole or half phrases, so each cut lands on one. render.mjs starts
// the track at MUSIC, which puts the first phrase on the end of the opening.
//
// A scene plays its recording from `from` to `to` (seconds), stretched to fit.
// `focus`: [seconds into the scene, phone size, height of the screen to centre
// on (0 top, 1 bottom)].
const STORY = {
  FPS: 60, BAR: 3.747, INTRO: 2.81, OUTRO: 4.9, SWAP: .9, MUSIC: 1.55,
  OUTRO_SHOTS: ['stats', 'budgets', 'home'].map(n => `../../build/screenshots/phone/en/${n}.png`),
  SCENES: [
    { clip: 'home', from: 1.0, to: 4.7, bars: 1, side: 'right', top: 'Your money,', accent: 'at a glance',
      sub: 'Net worth, spending and every account in one calm view.', focus: [[0, .92, .5]] },
    { clip: 'add', from: 1.3, to: 8.9, bars: 2, side: 'left', top: 'Log it', accent: 'in seconds',
      sub: 'Type it, say it or scan a receipt. Done.', focus: [[0, .92, .5], [1.9, 1.12, .64], [4.6, 1.12, .3], [6.5, .92, .5]] },
    { clip: 'stats', from: 1.35, to: 6.9, bars: 1.5, side: 'right', top: 'See where', accent: 'it all goes',
      sub: 'Clear charts by week, month and year.', focus: [[0, .92, .5], [2.1, 1.12, .38]] },
    { clip: 'budgets', from: 1.25, to: 5.3, bars: 1, side: 'left', top: 'Budgets that', accent: 'keep you on pace',
      sub: 'Know what is left, and for how many days.', focus: [[0, .92, .5], [1.7, 1.12, .4]] },
    { clip: 'coach', from: 0.05, to: 6.2, bars: 1.5, side: 'right', top: 'Ask your', accent: 'money coach',
      sub: 'An AI coach that knows your budgets and answers in plain words.', focus: [[0, .92, .5], [1.5, 1.14, .7], [4.4, 1.14, .62]] },
    { clip: 'wallets', from: 1.4, to: 5.4, bars: 1, side: 'left', top: 'Every account,', accent: 'one place',
      sub: 'Bank, cash, cards and savings, together.', focus: [[0, .92, .5], [1.7, 1.12, .38]] },
    { clip: 'encryption', from: 2.2, to: 4.9, bars: 1, side: 'right', top: 'Your data,', accent: 'encrypted',
      sub: 'Add a passphrase and not even we can open it.', focus: [[0, .92, .5], [1.8, 1.14, .42]] },
    { clip: 'dark', from: 1.1, to: 5.0, bars: 1, side: 'left', top: 'Light or dark,', accent: 'your choice',
      sub: 'Easy on the eyes, day and night.', focus: [[0, .92, .5]] },
  ],
};
