# The six effects from flight to settled glass

| Library key | Projectile | Impact | Ground particle pattern |
| --- | --- | --- | --- |
| `captive-sun` | The Captive Sun | Coronal Rain | Seven delayed drops strike fixed pits. Each impact throws up two sides of a crown. |
| `eclipse-engine` | The Eclipse Engine | Occultation | Two banks peel off the rim and travel toward opposite crescent tips. |
| `shear-star` | The Shear Star | The Breaking Wheel | Three clockwise hooks turn outward and release debris tangentially. |
| `fractured-helios` | The Fractured Helios | Threefold Rupture | Three staggered arms fork as the front expands. |
| `cobalt-undertow` | Cobalt Undertow | Tidal Rebound | Seven fronts spread out. Heavy debris then draws back through the lingering outward dust. |
| `viridian-thorn` | Viridian Thorn | Auroral Bloom | Five unequal pleats flare in the middle and narrow again at the tips. |

Motion and timing are defined in the [shockwave source](../helios-plasma-effects/lib/ground_shockwave.lua). The [six final WebPs](../portal/README.md) show each pattern in game.

## How a shot is assembled

1. The consumer chooses a family and components with [the graphics factory](../helios-plasma-effects/lib/graphics.lua). The projectile takes its animation and smoke from the flight component. The [trail definitions](../helios-plasma-effects/trails.lua) pair the moving filament and detached particles with their emission layers.
2. At contact, the consumer applies the explosion, scar and ground effects it registered. The hit effect belongs on each target in the consumer's damage area. The consumer chooses damage, radius and sound. The [working example](../helios-plasma-effects/examples/data.lua) shows the Factorio action structure.
3. The impact sprite and glow play once. The ground dispatcher samples the local tiles for the particle material. Each family keeps its own shockwave geometry when the impact is resized.
4. The glass cools over 120 poses, four ticks per pose. The native handoff leaves a static ground patch at the same world position. The [handoff implementation](../helios-plasma-effects/lib/scar_handoff.lua) and [alignment evidence](../docs/verification/1.0.0/scar-handoff.json) document the transition.

## Compare the sizes in the night range

The default board has one lane per family. In **Compare**, pick a single family to apply the six configurations below. Use **Fire all six** to synchronize the lanes, **Impact view** to follow a lane's hit area, and **Reset range** to clear the scars and restore the targets. The [layout source](../night-range/esir-plasma-range/night_layout.lua) supplies the same configurations to the prototypes and the test.

| Lane | Impact scale | Flight scale |
| ---: | ---: | ---: |
| 1 | 0.5 | 0.5 |
| 2 | 0.75 | 0.75 |
| 3 | 1 | 1 |
| 4 | 1.25 | 1.25 |
| 5 | 1 | 0.5 |
| 6 | 1 | 1.5 |

See the [library blueprint](plasma-effect-library.md) for registration, native timers and save lifecycle.
