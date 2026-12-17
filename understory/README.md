# Understory prototypes

Throwaway Godot scenes for *The Deep Wood*. Nothing here is the shipping game.

## Current main scene: cold open

```sh
godot --path understory
```

Route: dim ledge → bump trunk → jump log → crouch under root → two gaps → find Em (`E`) → follow
Em to the bright Crown shaft.

Controls:

| Key | Action |
|---|---|
| `A/D` or arrows | move |
| `Space` | jump; hold in air to glide |
| `Shift` | run |
| `Ctrl` | crouch |
| `E` | reach toward Em |
| `M` | map overlay (old prototype only) |
| `R` | restart |

Falling below the level respawns at the last safe point. No enemies, no combat, no pips.

Older movement sandbox:

```sh
godot --path understory scenes/prototype.tscn
```

Design notes: `docs/intro.md`, `docs/level-design.md`, `docs/story.md`.
