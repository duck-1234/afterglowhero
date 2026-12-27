# Audio cues

The looping campaign track remains `afterglow_theme.ogg`. Existing shot, jump,
player-hit, and ending cues remain in use. New generated PCM WAV cues are loaded
through fixed audio buffers and freed with their sound handles at game cleanup.

| Cue | File | Trigger |
|---|---|---|
| Menu move / confirm | `sfx_ui_move.wav`, `sfx_ui_confirm.wav` | Selection change, activation, story advance, and unmute |
| Melee swing / impact | `sfx_melee_swing.wav`, `sfx_melee_hit.wav` | Player melee start and confirmed hit |
| Web launch / release | `sfx_web.wav` | Web anchor attach or rope release |
| Enemy fire / defeat / explosion | `sfx_enemy_fire.wav`, `sfx_enemy_down.wav`, `sfx_explosion.wav` | Ranged enemy attacks, ordinary enemy defeat, bomber defeat |
| Pickup / rescue / checkpoint | `sfx_pickup.wav`, `sfx_rescue.wav`, `sfx_checkpoint.wav` | Health-energy pickup, civilian rescue, saved beacon |
| Boss warning / attack / phase / defeat | `sfx_boss_warn.wav`, `sfx_boss_attack.wav`, `sfx_boss_phase.wav`, `sfx_boss_down.wav` | Telegraph, attack release, phase change, boss defeat; the phase cue also marks first-boss mecha startup |
| Team assist | `sfx_assist.wav` | Q ability activation |

Enemy fire, defeat, boss warnings, melee impacts, and menu movement use short
cooldowns to prevent repeated triggers from becoming a wall of sound. The M key
continues to control master mute.
