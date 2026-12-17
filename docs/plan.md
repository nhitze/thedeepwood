# Plan / parking lot

Working notes for *The Deep Wood*. This is **not** the spec — `docs/spec.md` is the source of
truth for locked design. Items move here when they are ideas, open decisions, or sequenced work.

## Open decisions (from spec §15)

- [x] **§15.1 Noise mechanic** — accepted 2026-12-08 (Shade only, hunter only; legible tell
  required; first cut if scope slips).
- [x] **§15.2 Linger danger vs depth-only** — accepted 2026-12-08 (depth-only; "the draw" is
  story, not a timer).
- [x] **§15.3 Tone** — accepted 2026-12-08 (wonder with teeth → dread in Thicket → both in
  Rootvault).

## Next build (when we start coding)

1. Confirm §15.1–15.3 (or accept the recommendations as written). (done 2026-12-08)
2. Have a human open `docs/review.html` and confirm the band strips / movement loops read right;
   adjust palettes/figures from that feedback.
3. Level design draft: `docs/level-design.md` (13-room slice map, movement-first). Review/adjust.
4. Scaffold `understory/` as a real slice project: player FSM (Run/Air/Cling/Glide/Cut/Hurt
   scaffolded, Cut unused), one Crown room, Em follow/send. No enemies yet. (movement prototype exists.)
5. Beat 2 ("the long fall"): add cling, fall injury, first cut, first hunter; prove combat feel.
6. Keep `docs/spec.md` §14 DoD and §15 in sync as decisions land.

## Parked ideas (post-v0 / story pass)

- Ranged option (pick one after the slice exists): **thorn shooter** assembled from two pieces
  found in a level, or **short-range thrown knife**.
- Any second combat verb / defensive option (rejected for v0; see spec §8 / §15).
- **Intro "dark run" (chosen 2026-12-15):** 1–2 screens in near-darkness, navigate by sound
  (jump/land echoes), bump a trunk wall, jump a fallen log, crouch under a root, two gaps, then
  find Em by her glow getting brighter. Now a prelude before room 1: `docs/intro.md`, playable in
  `understory/scenes/cold_open.tscn`. Open: exact off-screen cause, sound cues, interact verb.
- **Coming-of-age arc (2026-12-09, idea, grill later):** young tender lost after an attack on the
  home settlement; finds Em; returns home by questing (bosses / collect weapon parts / catalyst →
  "evolution" into adult to reach home). Big scope; conflicts with current v0 slice locks (no
  bosses, no weapon ladder/parts, no drops) — treat as long-form story layer, not v0.

## Notes / risks

- Closer/flyer beat placement proposed in `docs/level-design.md` (closer room 7, flyer rooms 3/8)
  — still needs confirmation when greyboxing.
- Story draft exists (`docs/story.md`, v0.1). Dark-run is now a prelude before room 1
  (`docs/intro.md`); still open: exact intro cause, Rootvault gate image, naming, and whether `E`
  remains the Em verb.
- Noise (§15.1) is optional; hunter baseline is proximity + forward line of sight, so no
  dependency.
- Repo is not a git repo yet. If we want commit/PR workflow, initialize git and run
  `setup-matt-pocock-skills` before using the engineering workflow skills.
- `docs/review.html` has not been visually checked in a real browser in this environment (headless
  Chrome / `open` / screencapture were blocked earlier); needs a human look.
