# Room layout editing

Open `Room1` in the Asset Browser. The room is 5400 × 3038 so the long world fits inside room bounds while the room itself keeps a 16:9 aspect ratio. The visible play area is a 960 × 540 GUI canvas. Static ground, upper platforms, and web anchors are room instances with editor preview sprites.

## Stage layers

Use the layer eye icons to show one stage layout at a time in the Room Editor:

- `Stage 1 · Ground`, `Stage 1 · Platforms`, `Stage 1 · Web Anchors`
- Repeat for stages 2, 3, and 4.

Stages 1–3 use the long campaign width. Stage 4 has its own shorter ground (2200 world units) and anchor layout. The game controller selects matching layers using the internal names `Stage1_…` through `Stage4_…`; keep those internal names intact if renaming display labels in the IDE.

Move instances to reposition map geometry. Resize a platform instance horizontally or vertically to change its collision dimensions. Place an `Obj_anchor` on the matching stage's Web Anchors layer to create another grapple point. Enemy groups and pickups are managed by the stage-specific encounter lists in `Obj_game`; checkpoints and boss triggers are managed there as well.

The preview sprites exist for editing in the Room Editor; in-game geometry continues to be drawn by the world renderer.
