# Intro draft — cold open before Crown

Draft v0.1 (2026-12-15). Playable reference: `understory/scenes/cold_open.tscn`.
Source of truth for rules: `docs/spec.md`. Room map: `docs/level-design.md`. Story: `docs/story.md`.

## Decision taken

The dark run is a **short prelude before room 1**, not a reframe of Crown. Room 1 stays bright and
wonder-first (spec §11 / §15.3). The prelude is 1–2 screens of movement, ends with Em, then hands
off to “Guttering Lamps”.

The break is shown as a **snapped lamp-line** above the starting ledge. Its cause stays off-screen.
Do not show an attack, a boss, or a named antagonist here.

## Purpose

The intro answers three questions without dialogue:

1. Can the player move, jump and crouch under pressure?
2. Why is the light worth following?
3. Where does Em come from?

It does **not** introduce combat, cling, glide requirements, enemies, an inventory, or a level-up.

## Playable route (from the prototype)

| X range | Beat | Player action | Read / teaching | State |
|---|---|---|---|---|
| 0–430 | Wake-up | run right | dim ledge, snapped lamp-line behind, faint motes ahead | no light |
| ~430 | Trunk bump | jump | solid trunk blocks the straight line; “bump” label in prototype | still dark |
| ~740 | Moss log | jump | wider obstacle; variable jump gets used | still dark |
| ~1060 | Low root | crouch | overhang blocks standing height; head-check holds crouch | still dark |
| 1100–1250 | Gap A | run-jump | 150 px gap, landing 30 px lower | coyote/buffer matter |
| 1250–1900 | Lower bough | keep running | motes mark the line; darkness starts to lift slightly | no enemies |
| 1900–2060 | Gap B | run-jump | 160 px gap, landing 30 px higher | commitment |
| 2060–3050 | Approach Em | follow glow | brightest mote leads to Em; glow grows with proximity | light found |
| ~3050 | Em find | press `E` | glow stabilises, Em follows, darkness eases | bond starts |
| 3300–3450 | Gap C | run-jump | 150 px, Em now carried | light is help, not reward |
| 3450–5200 | Exit | run to shaft | pale canopy opening reads as “Crown” | handoff |

No fall death in the prelude. The prototype respawns at the last safe point; the real game should
treat a fall as a soft reset with no pip loss.

## Feel / presentation

- **Palette:** near-black blue-greens, moss green edges, warm amber only for motes/Em, pale cream at the exit.
- **Lighting:** darkness is a readable veil, not a blindfold. Geometry and motes stay visible.
- **Camera:** follows the player, no cinematic pan before control is handed over.
- **Sound (target, not implemented in prototype):**
  - footfall changes on moss vs bare wood;
  - trunk bump = dull knock;
  - landing = soft thud, louder on lower bough;
  - low root = hollow tick when head brushes it;
  - Em glow = low hum that steadies after the find.
  These cues carry the navigation; labels in the prototype are debug aids and should not ship.

## Handoff into room 1

When the player reaches the exit shaft, Em is already following and the screen brightens to the
Crown palette. Room 1 (“Guttering Lamps”) begins with the lamps failing in plain sight. The
player has not gained a weapon, ability, or item — only a relationship.

## Spec lock check

- No combat, no enemies, no bosses, no Claim actor on screen.
- No weapon parts, drops, XP, or progression gate beyond Em.
- No linger timer or depth penalty in the prelude.
- Interact is a single verb (`E`) used once for Em; later spec can decide whether it stays.
- Dark-run is a prelude, so spec §11 beat 1 stays Crown/bright/forgiving.

## Prototype state

Run it:

```sh
godot --path understory
```

Files:

- `understory/scenes/cold_open.tscn` — minimal scene root.
- `understory/scripts/cold_open.gd` — builds the route procedurally, owns Em/fall/HUD state.
- `understory/scripts/player.gd` — accepted movement script (run/jump/coyote/buffer/glide/crouch).
- `understory/scenes/prototype.tscn` — earlier movement sandbox, still available directly.

The prototype deliberately uses labels and simple shapes. It answers layout/feel questions only;
anything validated here should be folded into the real level, not shipped as-is.

## Still open

- Exact off-screen cause of the lamp-line break (rotten bough vs Claim tremor). Keep unresolved for now.
- Whether `E` remains an interact verb or the find becomes proximity-only.
- Whether Em follows immediately or waits for the exit.
- Final sound cues and how dark the first screen is on a real monitor.
- Whether Gap B needs a lower landing; playtest first.
