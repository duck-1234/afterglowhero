# AFTERGLOW HERO asset integration

The complete expansion pack from `AFTERGLOW-H 에셋` is copied to
`assetpack/expansion_pack/`. The new enemy, boss, and combat strips are in
`assetpack/09_combat/` and registered as GameMaker Included Files so runtime
`sprite_add()` can load them from the project working directory.

## Runtime-connected strips

- Enemy: Rustguard (6 frames), Chain Bomber (8), Rift Artillery (8), Echo
  Hunter (8). Their animation selects idle, walk, charge, and dash frames from
  the existing enemy state and cooldowns.
- Stage bosses: Ash Titan, Warden, and Null Hunter (8 frames each; source strips are Iron Maw, Binder, and Null Track).
- First boss fight: RED's mecha form (8 frames) replaces the temporary geometric mech drawing.
- Final boss phase 1, Mirror RED: the generated 4×2 grid is normalized into an 8-frame horizontal strip and used before the existing phase-two awakening.
- Final boss phase 2: `final_boss_phase2_refined_strip8.png` (8 frames).
  Idle, wind-up, attack, recovery, and hit frames are selected from boss state.
  The HUD calls this form The Last Hero.
- Combat: red/cyan impact, amber muzzle flash, enemy hit/defeat, explosion,
  final-boss energy slash, and final-boss energy lance.
- Title: `AFTERGLOW_HERO_title_no_menu.png` is used as the title-screen art; the
  existing menu buttons are drawn over its empty lower-left area.

`assetpack/09_combat/README.txt` documents the source strips' intended frame
alignment. The full expansion pack is retained in the project for future
background, tile, prop, pickup, and UI additions; those assets are not all
individually wired into gameplay yet.
