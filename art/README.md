# HELIOS production sources

| Directory | Editable material |
| --- | --- |
| [Original orbs](orbs) | The four original families each have a NeXus scene, its motion shader and recipe, and a presentation scene with the animated surface and particle poses embedded. |
| [Spectral collection](spectral) | Shared NeXus scene for Cobalt Undertow, Viridian Thorn and the six initial impacts. |
| [Full-radius impacts](impacts) | Six expanded NeXus impact effects designed for 64 pixels per tile. |
| [Trails](trails) | Six detached projectile accents and their motion recipe. |
| [Target hits](hits) | Surface and spark layers for entities caught in the blast. |
| [Scars](scars) | Ground contact, cooling emission and material inputs. The shipping sprites live in the six family folders inside the mod. |

The original [production notes](../scripts/art/plasma-projectiles/README.md), [art review](../scripts/art/plasma-projectiles/review.md) and [Quill consultations](consultations) document the bake and visual decisions. The [Blender preset](../factorioRenderingPreset_v4.blend) and shared emitter helpers accompany the scenes. The historical scripts retain their ESIR paths and expect the production workspace, Blender/NeXus installation and stage-specific caches. Historical simulation caches and intermediate rendered frames remain in the production workspace.

The [showcase master and verification](../docs/showcase) record the camera, capture, audio and final video hash. The [WebP manifest](../portal/images/index.json) records the source frame ranges, export resolution, playback duration and file hashes for the six final cuts.
