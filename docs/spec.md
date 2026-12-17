# The Deep Wood — spec draft

**Working title:** *The Deep Wood* (WIP — check name availability before we get attached)
**Status:** draft v0.4, 2026-12-08
**Locked so far:** human player · pixel art in the *Kingdom Two Crowns* vein · combat shape (§8) ·
movement-first build order · noise/depth-only danger/tone accepted as recommended (§15.1–15.3) ·
no implementation yet.

---

## 1. One-liner

A tender of the high canopy descends a world-sized forest after the light fails, with a glowing
animal that eats spores and hates being left behind.

## 2. Design pillars

1. **Down is the only direction that matters.** Every system is expressed as depth: danger,
   light, air, sound, the pet's mood, the story.
2. **Movement is the verb — combat included.** The strike uses the same tool as traversal: you
   cut *things*, whether that is a vine in your path or something that wants you dead. No weapon
   ladder, no equipment screen, no damage numbers.
3. **The forest is a character, not a backdrop.** It reacts: closes, dims, floods, exhales.
4. **The pet is a mechanic, not a mascot.** It is your light, your warning, and your hands.

## 3. IP posture (important)

*Midworld* (Alan Dean Foster, 1975) is the tonal reference. We take a **premise**, not a text.

**We keep (ideas / genre furniture):**

- A planet dominated by a continent-sized, multi-layered forest.
- A culture adapted to living vertically inside it.
- A bonded non-human companion animal.
- Descent through ecological strata as the spine of the story.
- An ecological cost when outsiders arrive to extract.

**We must not use:** the titles *Midworld* / *Mid-Flinx*, the Humanx Commonwealth, the names
Born, Losting, Home Tree, They-Who-Keep, furcot, "emfoling", the burl-drug plot, or the
mind-absorbed-into-the-planet ending. No scene, line, creature design, or character from the
novel gets adapted one-to-one.

**Our own inventions:**

| Thing | Ours | Notes |
| --- | --- | --- |
| World | **Vess** — a forest world, ~600 m of living height | Not a "rainforest planet" nickname |
| Player | A **human tender** (graft-keeper) of the **Loom**, a woven canopy settlement | Not a hunter; no love triangle, no rival |
| Pet species | **glim** — a four-limbed gliding spore-eater | Glows through a throat sac, not photosynthesis-bond mysticism |
| Pet individual | **Em** | Player names it; no destiny |
| Descent structure | **Bands**: Crown, Shade, Thicket, Rootvault | Ecological, not mystical |
| Pressure | the **draw** — an unexplained downward pull the forest exerts | Ambiguous, not a villain |
| Outsiders | **the Claim** — a salvage charter already inside the tree, heard not seen | Drones/logs only in the slice |
| Combat tool | a **graft-blade**, a living cutting edge grown from the player's own tools | Cuts vines *and* flesh; one verb |

If this ever ships, get a lawyer to read it. Until then: our names, our plot, our creatures.

## 4. Fantasy

You are not a hero. You are the person who climbs. The settlement's lamps are guttering because
something in the lower bands has changed, and the only things that still work up here are you,
your blade, and a small animal that glows when it is scared.

## 5. Setting: the four bands

Descent is continuous — one level, four textures. Each band changes one dominant *rule*.

| Band | Depth | Dominant rule | Light | Palette |
| --- | --- | --- | --- | --- |
| **Crown** | 0–150 m | Wind and gaps. Jumping is generous; falling is not punished yet. | Bright, dappled | Bleached greens, cream, sky |
| **Shade** | 150–330 m | Things that hunt by sound. Movement has a *volume*. | Dim, blue-green | Desaturated teal, wet brown |
| **Thicket** | 330–480 m | The forest closes: sticky surfaces, thorn lattices, spore clouds. | Almost none — Em is the light | Deep blue, sickly amber accents |
| **Rootvault** | 480 m+ | Air is wrong. Breath is a resource; sinkholes are one-way. | Bioluminescent veins | Near-black, cold violet |

Danger escalates with depth through six knobs only: **light level, fall distance, predator
aggression, air time, hazard density, distance between perches.** That is the whole escalation
model — resist adding more.

## 6. Core loop

- **Moment:** read the geometry → choose a line (jump, cling, glide) → land → keep descending.
- **Minute:** cross a "room" (one screen-and-a-half), fight or slip past one threat, feed Em once,
  reach a perch.
- **Session (slice):** descend three bands, learn three traversal tools, reach the Rootvault
  gate, see the thing that caused the draw, cut to black.

Failure is *setback*, not punishment: returned to the last perch with injuries, Em recovers, the
room resets. No lives, no score, no death screen.

## 7. Player movement (target numbers, all tunable)

Units are pixels at 1920×1080 design resolution; 48 px = one "step".

| Property | Value | Why |
| --- | --- | --- |
| Run speed | 260 px/s | Readable, deliberate; not a runner game |
| Ground accel / friction | 1800 / 2400 px/s² | Snappy stops |
| Gravity | 1400 px/s² | Floaty enough to feel arboreal |
| Jump velocity | −520 (≈96 px peak ≈ 2 steps) | Just clears two tiles |
| Coyote time / jump buffer | 0.12 s / 0.12 s | Forgiveness without auto-pilot |
| Variable jump | early release halves upward velocity | Precision |
| Terminal fall speed | 900 px/s | |
| Cling slide / climb | 90 / 120 px/s, 3 s grip stamina | Trees are grippable, not stairs |
| Glide fall / drift | 120 px/s down, 300 px/s sideways | The one "superpower" |
| Fall injury | > 340 px without glide | Depth has a price |

**Traversal tools (three, that's all):**

1. **Cling** — grab fibrous surfaces (vines, bark, cables). Enables vertical shafts.
2. **Glide** — deploy a leaf membrane; trades height for horizontal reach.
3. **Breath** — hold breath to survive spore clouds and low air; not a combat tool.

Each is found *in* the world, not bought. Each is also a soft key: a gap that is merely hard
before Glide becomes trivial after it, and a room behind a spore cloud is only readable with
Breath. No lock-and-key UI, no ability menu.

**Out of scope:** weapon ladder, inventory, ranged attacks (v0), dodge-roll, double jump,
wall-jump chains, stamina attacks, i-frames, hitstop beyond ~3 frames, boss with phases.

## 8. Combat (v0 — locked 2026-12-04)

Deliberately small and *not* a separate system with its own progression.

**One verb.** A short graft-blade arc. Tap to cut; held to "graze" a vine (same animation).
No parry, no throw, no dodge button, no second attack.

| Phase | Time | What it is |
| --- | --- | --- |
| Wind-up | 0.14 s | the "too late" window |
| Active | 0.10 s | the hit: ~120° in front, ~70 px reach, slight vertical bias |
| Recovery | 0.16 s | overcommit; a whiff cannot cancel into another cut |

- **No aiming.** Front arc only: no up/down attack, no separate air attack. Flyers must enter
  your band or be bypassed. Usable on the ground, in the air, and while clinging; using it
  mid-glide cancels the glide and you fall.
- **Timing is the whole skill.** Predators telegraph for 0.6 s. A cut whose active frame lands
  during the telegraph **interrupts**: 0.9 s stagger, harmless, visibly stumbling. You can run
  past a staggered enemy — that is what "opens a route" means. A second cut during the stagger
  kills. A cut that starts too late takes the hit like anything else: no armour, no trade.
- **Three responses, not three builds:** move, interrupt, distract with Em. Every encounter has
  a no-cut, no-damage route. Pacifism is inviolable, not aspirational: if a room cannot be
  crossed without a cut, the room is wrong.
- **Reward is route and quiet, plus two authored spore clusters** — one in Shade, one in
  Thicket — each guarded by a hunter. Kill the guard and Em can feed. Hand-placed, never
  dropped; the remaining clusters are unguarded and sit on the traversal route. No XP, no
  weapon upgrades, no loot.
- **No weapon ladder, no inventory, no damage numbers.** The only persistent gain stays Em's
  light tier.

**Roster (v0).**

| | Hunter | Closer | Flyer |
| --- | --- | --- | --- |
| Detect | proximity + forward line of sight; short patrol leash | you on its plane | none — the patrol path is the tell |
| Tell → attack | 0.6 s crouch → ground lunge | 0.6 s lean → one-body-length surge | fixed path through a shaft |
| Cuts to kill | 2 (interrupt, then follow-up) | 2 (interrupt, then follow-up) | 1 |
| Role | attention predator; Em can distract it | corridor pressure; blocks a route | moving hazard |
| Guards a cluster | yes (the two authored ones) | no | no |

The closer never leaves the ground and never leaps; its surge is a committed attack like any
other. The hunter is designed to work without noise — if §15.1 is enabled, hearing becomes a
second detect trigger in Shade only, with no redesign.

Risk to watch: adding a strike invites "kill everything" design. The moment enemies become
health sponges, require specific weapons, or gate a room, this stops being the game in the pitch.

**Parked for after v0:** a ranged option. Two candidate shapes — a thorn shooter assembled from
two pieces found in a level, or a short-range thrown knife. Not in this slice; decide later.

## 9. The pet: Em

A glim: cat-sized, four limbed, glides on a membrane, eats spores, glows through a throat sac.

**Always on (passive):**

- Follows at ~60 px, lagging; occluded by foliage (a real 2.5D read of where it is).
- Emits a light radius (220 px, grows to ~340 px after three feedings).
- **Dreads the dark**: below a light threshold it drifts closer and dims less — the game's
  implicit "you are too deep" signal.
- **Chirps at threats** 1.2 s before they commit (predator wind-up, crumbling ledge, gas).

**One button (context-free):**

- **Send** — Em flies to the point ahead of you (max 400 px, 6 s), then returns. Uses: light a
  dark shaft, trip a seed pod, distract a hunter, fetch a spore cluster. A distracted hunter
  treats Em's position as its next investigate point and commits there for 3 s; while she is
  away you lose her light radius and her warning chirp. No cooldown on Send itself. It cannot
  die; if it gets stuck it "pops" back with a cost (light dims for 10 s).

**Feeding (no currency):**

- Spore clusters are the only pickup. Feed Em to grow light; light is the only progression axis
  in the slice. Three feedings = tier 2. That is the entire upgrade system.

**Deliberately omitted:** pet commands menu, pet combat, pet permadeath, pet inventory, pet
dialogue.

## 10. Danger and health

- 3 pips. **Falling**, **contact** with a predator or hazard, or a **committed attack** costs
  one; **air/spore exposure** drains a bar. A staggered enemy is harmless for its 0.9 s.
- **Hit resolution (no i-frames).** A hit costs 1 pip, pushes the player ~80 px away and locks
  control for 0.18 s (a jump pressed during the lock is buffered). The enemy recoils ~60 px and
  enters a 0.50 s recoil state, then re-engages. The mutual push plus recoil is what stops one
  overlap from costing a second pip — there is no invulnerability timer. If a hit pushes you
  off a ledge, the fall rules apply; that is the forest being honest.
- At 0 pips: not death — a **spill**. You return to the last perch, the room resets fully
  (enemies, hazards, Em's position), and you lose one fed light tier **if you have one**. At
  tier 0 you lose only time and position. Consumed clusters stay consumed, so a spill can
  never be farmed for light. No softlock.
- Perches are checkpoints and the only safe save points. Place them 60–90 s apart.
- Predators are **avoidance puzzles with optional violence**, never damage sponges. Threats
  telegraph; Em warns; the forest gives you a route if you look.

## 11. Structure of the slice (≈20 min)

| Beat | Band | Teaches | Ends with |
| --- | --- | --- | --- |
| 1. Guttering lamps | Crown | run, jump, coyote time | first big gap you cannot clear |
| 2. The long fall | Crown→Shade | cling, fall injury, first cut | perch 1 |
| 3. Quiet please | Shade | movement volume, Send as distraction | perch 2 |
| 4. The closing room | Thicket | glide, spore clouds | perch 3 |
| 5. Hold your breath | Thicket | breath, darkness, Em's light | Rootvault gate |
| 6. The draw | Rootvault | nothing new — payoff | cut to black |

One "room" = 1–2 screens. Six beats, ~14 rooms total. That is the whole slice.

## 12. Visual direction

**Pixel art in the Kingdom Two Crowns register:** small sprites, careful silhouettes, limited
palettes per band, big soft light, slow ambient motion, parallax depth, very little outline.
Think readable at a glance rather than dense detail.

**2.5D is presentation only.** Four cheap tricks:

1. **Parallax stack:** 5–6 layers per band (sky haze → far trunks → mid foliage → play plane →
   near foliage → foreground occluders that pass over the camera).
2. **Y-sorting** on the play plane, so vines and roots occlude the player correctly.
3. **Foreground occlusion** at the screen edge — the player is briefly hidden behind a leaf
   mass, the strongest depth cue available without 3D.
4. **Atmosphere:** depth-based fog bands, god rays in the Crown, drifting motes in the Thicket.

**Non-goal:** navigating into depth (no lane switching, no 2.5D collision). If we ever want
that, it becomes its own spec.

Rejected alternative: 3D environment + 2D gameplay plane. 5–10× the asset cost for a look we
can fake with parallax and occlusion.

## 13. Implementation sketch (not started)

```
res://
  scenes/levels/band_01_crown.tscn …      hand-authored, TileMapLayer + placed props
  scenes/actors/player.tscn               CharacterBody2D + FSM (Run/Air/Cling/Glide/Cut/Hurt)
  scenes/actors/glim.tscn                 Node2D + follow/send/panic states
  scenes/hazards/{hunter,closer,flyer,spore_cloud,ledge}.tscn
  scenes/props/{perch,spore_cluster,seed_pod,vine}.tscn
  autoload/game_state.gd                  depth, pips, light tier, perches, respawn
  autoload/audio.gd                       band-based ambience crossfade
  ui/hud.gd                               pips, breath bar, light indicator (diegetic where possible)
```

- Player: one explicit FSM in a single file; coyote/buffer timers live in Air.
- Em: steering + raycast checks; `NavigationAgent2D` is overkill for a slice.
- Levels: `TileMapLayer` for collision, hand-placed set pieces. No procedural generation.
- Save: `GameState` dict → `user://save.cfg` on perch. One slot.
- Target: locked 60 fps at 1920×1080 on an M1, GL Compatibility renderer.
- Build order: player FSM + one Crown room + Em follow/send first. Combat lands at beat 2
  ("the long fall"), once movement is worth building enemies around.

## 14. Definition of done for the slice

- [ ] One continuous descent, Crown → Rootvault gate, no loading between bands.
- [ ] Cling, Glide, Breath each taught once and used once under pressure.
- [ ] Combat readable: telegraph → cut or evade → consequence, with no weapon UI.
- [ ] Em: follow, warn, send, feed — all four visible in a 20 s clip.
- [ ] Two predator archetypes passable without damage once understood.
- [ ] A full pacifist run of the slice is possible: no cuts, no damage, no gated room.
- [ ] One overlap costs exactly one pip; knockback and recoil separate reliably without i-frames.
- [ ] Perch respawn works; spilling costs light, not progress.
- [ ] Depth reads as danger without a single tutorial popup.
- [ ] 60 fps, stable; no inventory, no menus beyond pause, no weapon ladder.

## 15. Decisions

**Resolved:** human player · combat included · pixel art (*Kingdom*-like) · title *The Deep Wood*
(WIP) · combat shape (§8) · noise (§15.1) · depth-only danger (§15.2) · tone (§15.3).

### Combat shape — resolved 2026-12-04

One verb, locked; the model lives in §8. A committed 0.40 s arc, front-only, contact and
committed attacks cost a pip, knockback plus recoil instead of i-frames, two predators and a
flyer hazard, pacifism inviolable, reward is route/quiet plus two guarded spore clusters.

Rejected: a second verb (parry, throw, step-back) — roughly doubles enemy-design work and
weakens "movement is the verb"; 8-way aim — input and animation cost for little gain in a
side-on game; contact without damage — bodies read as ghosts; interrupt kills outright —
combat turns binary and the stagger stops opening routes; ranged in v0 — parked, not cut:
thorn shooter (two found pieces) or short-range thrown knife, decided after the slice.

### 15.1 Noise — accepted (recommended) 2026-12-08

In, but only for the Shade band and only the hunter. Run is loud, walk/land soft is quiet; the
hunter homes in on the last heard position (a second detect trigger alongside proximity + line of
sight, per §8). Legibility is required: a soft sound ring around the player, the hunter's head
turn, Em flattening her ears. If that read fails, or if scope slips, this is the first system cut.

### 15.2 Danger is depth-only — accepted (recommended) 2026-12-08

No linger timer. The forest gets worse as you descend; standing still to read geometry or watch a
telegraph is always allowed. "The draw" is a story fact, not a clock. Revisit only for a later
game once movement is learned.

### 15.3 Tone — accepted (recommended) 2026-12-08

Wonder with teeth at the top, dread arriving in the Thicket, both present in the Rootvault. Crown
is bright and curious; violence lands harder because of the contrast. This drives palette and sound
(§5, §12), not plot.

**Open:** none blocking the v0 slice. Next design choice that will need a call is closer/flyer
beat placement when laying out rooms (noted in `docs/plan.md`).


