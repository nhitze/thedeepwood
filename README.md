# Bamm Bamm

Two things live here:

- **`docs/spec.md`** — the actual project: *The Deep Wood*, a 2.5D sidescroller about descending a
  world-sized forest with a glowing animal. Draft v0.4, combat + §15 decisions locked, open for comments.
- **`docs/review.html`** — a zero-dependency draft viewer: four animated band strips plus the
  movement loops (run, jump, cling, glide, cut, glim, spill). Drop a PNG/GIF onto a strip to
  review a real draft. Open it directly in a browser.
- **`understory/`** — throwaway Godot prototypes for the real game. Current main scene is the
  playable cold open (`docs/intro.md`): `godot --path understory`.
- **A warm-up toy** — the tiny dodge-and-collect game below, built to shake the rust off Godot.
  It is not the game; it is the tutorial we wrote for ourselves.

**Tooling:** Matt Pocock's agent skills are vendored in `.opencode/skills/` (31 of them, MIT);
provenance, exclusions and the update command are in `docs/skills-provenance.md`.

A deliberately tiny Godot 4 game: steer the ship, catch the golden crystals, dodge the red bombs.
Built as a quick tour of the things you touch in almost every 2D project — scenes, instancing,
signals, input actions, particles, tweens and a bit of UI.

## Run it

```sh
godot --path .          # from this directory
```

Or open `Godot.app` → **Import** → pick this folder → **F5**.

## Controls

| Key            | Action        |
| -------------- | ------------- |
| `WASD` / arrows | move         |
| `R` / `Enter`   | restart (after game over) |

## What to poke at

| File                            | What it demonstrates                                                    |
| ------------------------------- | ----------------------------------------------------------------------- |
| `project.godot`                 | Input map (`move_*`, `restart`), window/stretch setup, renderer choice    |
| `scenes/main.tscn`              | Scene composition, `CanvasLayer` + anchored UI, gradient background       |
| `scripts/main.gd`               | Spawning via `preload` + `instantiate`, difficulty curve, tweens, shake   |
| `scenes/player.tscn`            | `CharacterBody2D`, `move_and_slide`, drag/friction, particle trail        |
| `scenes/orb.tscn` + `orb.gd`    | `Area2D` + `body_entered`, exported enum for two variants (crystal/bomb)  |
| `scenes/burst.tscn` + `burst.gd`| One-shot `CPUParticles2D` that frees itself                              |

No textures, no imports — every shape is a `Polygon2D`, so the whole project is readable text.

## Try this next

- Swap the diamond hull for a sprite (`Sprite2D` + a PNG).
- Add a "gold rush" pickup that doubles points for 5 seconds.
- Give the player a dash on `Space` (tween the speed, add cooldown in the HUD).
- Add a `Camera2D` and shake *it* instead of the `World` node.

## Smoke test

```sh
godot --headless --path . tests/smoke.tscn
```

Checks that a player-orb overlap fires `picked_up` exactly once, that `is_bomb()` reports the
right kind, and that three hits bring up the game-over overlay. Prints `SMOKE PASS` and exits.

## Editing while it runs

GDScript is not compiled to a separate artifact — scripts are parsed when loaded, so there is no
build step. What reloads when:

| Launched how            | `.gd` saved           | `.tscn` / scene tree   | `.gdshader` | assets |
| ----------------------- | --------------------- | ---------------------- | ----------- | ------ |
| From the editor (`F5`)  | reloads into the live game | restart (Remote tab to poke around) | reloads | reimports |
| CLI (`godot --path .`)  | nothing               | nothing                | nothing     | nothing |

Two loops worth knowing:

```sh
python3 tools/live.py          # CLI run + auto-restart on save (~1s, state resets)
python3 tools/live.py --headless   # same, no window; useful for error checks
```

`tools/live.py` watches `*.gd`, `*.tscn`, `*.tres`, `*.gdshader` and `project.godot`, kills the
game and relaunches it. Hot reload from the editor is faster and keeps your score, but a restart
is the only way to pick up scene-structure edits either way.

## Reading the screen as text

For agents (or humans) without an image display, frames can be described as text:

```sh
tools/see.sh 200        # record 200 frames (3.3s), describe the last one
python3 tools/eyes.py frame.png 60   # describe any recorded frame
```

Output is a coarse ASCII map plus per-colour blobs with pixel bounding boxes:

```text
* crystal: 3 blob(s), 617 px total
   px=  206 centre=( 719, 312) bbox=( 702,294)-(736,330)
@ player: 1 blob(s), 120 px total
   px=  120 centre=( 575, 469) bbox=( 562,450)-(588,488)
```

Handy for "did the thing actually render where I meant" checks without eyeballs.

Anything that produces a PNG works, including a normal macOS screenshot:

```sh
python3 tools/eyes.py ~/Desktop/Screenshot*.png
```

(Reading a *live* window via `screencapture` needs Screen Recording permission for the app
running the agent; a manual screenshot avoids that entirely.)

## Playtesting without hands

```sh
godot --headless --path . tools/play.tscn              # bot chases crystals, dodges bombs
PLAY_SPEED=8 godot --headless --path . tools/play.tscn # 8x wall clock
```

Prints a score/lives trace every 5 simulated seconds and a summary. The bot steers with
`Input.action_press`, so it exercises the same movement path a player does.

Note: the bot is deliberately simple (pull toward nearest crystal, 180 px bomb repulsion). A 1x
run currently ends at 120 s with ~83 points and 0 hits — i.e. the bot outclasses the game, which
is the signal that bombs are cheap to dodge. `PLAY_SPEED` speeds up the wall clock but coarsens
the bot's reaction time, so don't read balance from accelerated runs.


