# Hello Gravel

A tiny single-screen retro arcade game. Drive a dump truck, scoop up gravel,
and haul it to the house to score — while timing your crossings of a busy
**+ crossroads** patrolled by steamrollers. 60-second runs, a high-score board,
and an original 8-bit hard-rock soundtrack.

**▶ Play it:** _(GitHub Pages link — see the repo's Pages settings)_

## Controls
- **Arrows / WASD** — drive
- **Enter** — start / confirm
- **Esc** — pause
- **M** — mute

Click the game once first so it has keyboard focus.

## How it works
One self-contained `hellogravel.html` file — no build step, no dependencies, no
external assets. All art is canvas pixels, all sound and music are generated
in-code with the Web Audio API. Locked 256×240 NES-style resolution with a
restricted palette and a pixel font.

## Global leaderboard (optional)
The high-score board is local to each browser by default. To make it a shared
worldwide board, create a free Supabase project, run the SQL in
[`SUPABASE_SETUP.sql`](SUPABASE_SETUP.sql), and paste your Project URL + anon
key into the config block at the top of `hellogravel.html`.

---
Built with Claude Code.
