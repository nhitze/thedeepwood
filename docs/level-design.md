# Level design draft — *The Deep Wood* slice

Draft v0.1 (2026-12-09). Movement-first: rooms are layout intents, not final geometry.
Source of truth for rules: `docs/spec.md`. This doc only places those rules into rooms.

## Scope

- One continuous descent, **Crown → Rootvault gate**, no loads.
- 6 beats, **13 rooms** (1 room = ~1–2 screens). Target ~20 min first clear.
- Maps to spec §11 beats: B1=1–2, B2=3, B3=4–5, B4=6–7, B5=8–9, B6=10–13.
- Perches 60–90 s apart. No tutorial popups; teach by layout.

## Legend

- **Move:** run/jump = base, Cl = cling, Gl = glide, Br = breath, Cut = graft-blade.
- **Threats:** H = hunter, C = closer, F = flyer (hazard). `*` = guarded spore cluster (optional reward, pacifist route exists).
- **Em:** follow/warn always; Send noted where it solves a read.

## Band / room draft

| # | Beat / band | Room (working name) | Teaches / tests | Threat / reward | Checkpoint / exit |
|---|---|---|---|---|---|
| 1 | B1 Crown | **Guttering Lamps** | run, jump, coyote/buffer feel, safe fall | none | lamp-lit perch; see big gap |
| 2 | B1 Crown | **Canopy Gap** | commit to a long jump; read landing (gap you cannot clear from B1 start) | none | lands on lower bough |
| 3 | B2 Crown→Shade | **The Long Fall** | first real drop, fall-injury lesson, **Cling** on fibrous wall, **Cut** taught (vine-graze same arc) | F patrols vertical shaft (hazard, path tell; 1 cut or dodge); cut vine to open exit | perch 1 below shaft |
| 4 | B3 Shade | **Quiet Please** | first predator read, movement volume/noise, soft landing/walk | H patrols, proximity/LOS (noise trigger here if §15.1 on); *guarded cluster* (optional) | narrow ledge (no save) |
| 5 | B3 Shade | **Send the Light** | **Send** as distraction/light probe; pacifist bypass | H guards route; pacifist line via Send + ledge timing | perch 2 (save) |
| 6 | B4 Thicket | **Spore Veil** | darkness read, Em glow value, spore cloud intro | spore cloud (Breath teaser, survivable shallow) | dim ledge (no save) |
| 7 | B4 Thicket | **The Closing Room** | **Glide** taught; tight gap + closing pressure | C owns narrow ledge (corridor pressure); pacifist by waiting/alternate drop | perch 3 (save) after glide line |
| 8 | B5 Thicket | **Needle Run** | glide under pressure + thorny floor punishment | F crosses glide lane (hazard); *guarded cluster* (H, optional) | safe shelf (no save) |
| 9 | B5 Thicket | **Hold Your Breath** | **Breath** taught; dark + spore cloud combo, Em light matters | spore cloud + low air | Rootvault threshold (no save) |
| 10 | B6 Rootvault | **Cold Veins** | use all tools; no new mechanic | H + darkness (hardest read) | last ledge before sump (no save) |
| 11 | B6 Rootvault | **The Sump** | air/breath pressure, vertical choice | spore sink + fall risk; optional bypass cut on vine only | narrow ledge |
| 12 | B6 Rootvault | **The Draw** | payoff traversal, nothing new | ambient pull/visual draw (no timer), no mandatory combat | gate approach |
| 13 | B6 Rootvault | **Gate** | exhale / story beat | none | cut to black |

## Placement notes (proposed)

- **Closer:** room 7 "The Closing Room" (Thicket) — first narrow corridor where space pressure reads.
- **Flyer:** room 3 shaft (first vertical read) and room 8 glide lane (path-tell hazard). Never guards clusters.
- **Guarded clusters (2):** room 4 (Shade, H) and room 8 (Thicket, H). Both have visible pacifist routes.
- **Noise (§15.1):** only rooms 4–5 (Shade, hunter). Tell required: sound ring / hunter head turn / Em ears flatten.
- **No linger timer (§15.2):** every room playable at rest.
- **Perches (saves):** room 1 (start perch), room 3 perch 1, room 5 perch 2, room 7 perch 3, plus Rootvault gate approach treated as final threshold (or a perch 4 if playtest needs it). Rooms between perches stay within the 60–90 s target.

## Pacing / difficulty

- Crown: bright, forgiving, teach movement confidence.
- Shade: dimmer, first threat, sound discipline.
- Thicket: dark/ cramped, glide+breath, highest hazard density.
- Rootvault: dread payoff, no new verbs, reads as consequence.

## Open level questions

- Exact tile metrics / camera bounds per room (decide during greybox).
- Whether room 3 is one room or split (fall + shaft) — keep as one until it feels too long.
- Rootvault room count can compress to 2 if pacing drags (keep gate as its own beat).
- How the dark-run intro idea maps onto B1 (before room 1, or reframe room 1) — deferred to intro pass.
