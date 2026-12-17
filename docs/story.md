# Story draft — *The Deep Wood*

Draft v0.1 (2026-12-10). Story serves movement and descent. This is a slice story, not the full
game. Source of truth for rules/names: `docs/spec.md`. Room map: `docs/level-design.md`.

## Story goals

- Give the descent a human reason.
- Keep the tender competent but young/vulnerable — not a chosen hero.
- Make Em a found relationship, not a quest reward.
- End on a question, not a victory.
- Stay inside v0 locks: no bosses, no weapon parts, no drops/XP, no chosen-one prophecy, no
  Midworld terms/plot.

## Slice premise (v0)

The **Loom** is a woven canopy settlement in Vess's Crown. Its lamps are fed by living light
cultures tended by **tenders**. The lamps gutter — not all at once, but in a slow failure that
means something below has changed.

You are a young tender sent to check the lower line. The descent is supposed to be routine.
It isn't. The forest is quieter in the wrong places, louder in others. Far below, **the Claim** (a
salvage charter) has cut into the living wood; their drones and abandoned gear are the only sign.
The real problem is older: **the draw**, a pull in the grain of the forest, dragging life and
light downward.

The slice ends at the Rootvault gate: you see the source of the draw (a wound/opening/machine
scar — exact image TBD) and cut to black. You do not fix it in v0.

## Player character

- **Role:** young tender (graft-keeper apprentice), human.
- **Age/read:** old enough to climb alone, young enough that this is the first descent that
  matters. "Coming of age" is a tone, not a level-up system.
- **Want:** restore the light, get back to the Loom.
- **Need:** learn to read the forest instead of forcing it.
- **Tool:** graft-blade — a living cutting edge grown from tending tools. It cuts vines and,
  when needed, flesh. Same motion, different cost.
- **No:** prophecy, dead-parent revenge plot, voiceover monologue, romance, dialogue trees.

## Em (relationship beat)

Em is a **glim** — a small four-limbed gliding spore-eater with a throat-sac glow. Glims are known
to tenders but not pets; they come and go.

In the slice, Em is found alone near the damaged edge where the light is failing. Em is scared of
the dark and drawn to the player's movement/light. The bond is practical first: Em lights the way,
warns, distracts; the player feeds Em spores and does not leave Em behind.

By the Rootvault, Em's behaviour should read as trust: closer in dark, braver when sent, dim when
separated too long. No dialogue. No name popup required (name can exist in UI/spec only).

## Beat-by-beat (maps to level design)

| LD beat / rooms | Story beat | Player feel |
|---|---|---|
| Prelude (proposal, see below) | Disoriented in dark after a break/fall; follow a faint glow; find Em. | Lost, careful, relief. |
| B1 / 1-2 Crown | Reach familiar canopy line; lamps gutter; the descent route is open. | Wonder, routine broken. |
| B2 / 3 Long Fall | The safe route is gone; first real danger; commit downward. | "I can't go back the easy way." |
| B3 / 4-5 Shade | Signs of life that hunts by sound; first Claim traces (cut cable/drone husk). | Quiet tension. |
| B4 / 6-7 Thicket | Forest closes, light matters, Em becomes necessary. | Dependence/trust. |
| B5 / 8-9 Needle/Hold Breath | The air is wrong; the way home is farther than expected. | Endurance. |
| B6 / 10-13 Rootvault/Gate | Biolum veins, the pull of the draw, glimpse of the wound/cause. | Dread + awe. Cut to black. |

## Intro proposal (reconciles dark-run idea)

**Problem:** The parked intro idea starts in near-darkness with sound-led movement and finding Em.
That conflicts with spec §11 beat 1 (Crown, bright, teach jump/coyote) and §15.3 (wonder first).

**Resolution: short prelude before room 1 (chosen 2026-12-15).**

1. **Black/dim screen, 1–2 screens.** A snapped lamp-line hangs behind the starting ledge. The
   cause stays off-screen; no attack is shown.
2. **Movement tutorial by feel:** walk, bump trunk, jump log, crouch under root, two short gaps.
   Sound cues are the target (landing thud, bump knock, hollow space under root); the current
   prototype uses debug labels instead. No enemies, no fall death.
3. **Find Em:** a faint glow pulses ahead; it gets brighter as the player approaches. Press `E` to
   reach Em. Em's glow stabilises, follows, and eases the darkness — first light source.
4. **Transition to Crown:** run to a pale canopy shaft. Room 1 "Guttering Lamps" begins here, with
   wonder intact.

This keeps the dark-run as a movement-first cold open, but preserves Crown as the first real band.
It also makes Em's glow meaningful immediately. Full route and prototype notes: `docs/intro.md`.

**Alternative (rejected for v0):** make room 1 dim and reframe Crown as post-attack dusk. Cheaper,
but flattens the tone arc and weakens §15.3.

**Open intro decisions:** exact off-screen cause of the break; whether `E` remains a verb or the
find becomes proximity-only; whether Em follows immediately or waits for the exit.

## Long-form arc (parked, post-v0)

User idea to preserve for later (not v0 scope):

- Young kid/tender is separated after an attack on the home settlement (the Loom).
- Finds Em in the dark.
- Must find a way home through deeper danger.
- Quest structure: beat bosses, collect weapon parts, later find a catalyst that triggers an
  "evolution"/coming-of-age change that allows return to the home settlement.

**How to hold it without breaking v0:**

- v0 is the **inciting descent**: separation/lamp failure → find Em → reach Rootvault gate → see
  the draw/wound → cut to black.
- The "attack on home settlement" can be the off-screen cause of the prelude break, but the attack
  itself is not shown and no revenge quest starts in v0.
- "Bosses / weapon parts / catalyst / evolution" are **post-v0 only**. They conflict with current
  locks (no bosses, no weapon ladder/parts, no drops, one verb, Em light is the only progression).
  If used later, they need a new spec version and a deliberate scope decision.
- The emotional arc can stay: lost child -> capable tender. The mechanical arc must not.

## Claim / antagonist note

The Claim is pressure, not a boss faction in v0. Show them through environment: cut marks,
abandoned spool drone, dead lamp culture, a dropped tag. No human enemy, no dialogue. Their
presence explains damage; the draw is the deeper mystery.

## Open story questions

- What exactly caused the prelude fall/break? (lamp-line snap / Claim tremor / rotten bough)
- Is the player called "tender" in-game, or is that only spec language?
- What is the Rootvault gate image: wound in wood, machine scar, glowing sink, hanging seed?
- Do we name the player, or leave unnamed?
- Does "home settlement" stay named **Loom** everywhere in UI/text?
- Is the long-form return-home arc the sequel to this slice, or a replacement for the Rootvault
  ending?

## Next

- Grill story decisions (intro cause, gate image, naming, long-form arc boundary).
- Then write `docs/intro.md` / intro room spec and prototype the prelude before Crown room 1.
