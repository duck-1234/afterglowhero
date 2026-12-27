/// Update camera follow and stage completion before publishing the render offset.
if(mode=="play") ag_step_finish();
render_camera=floor(camx);
if(mode=="play" && !arena_pan && !boss_active && victory_timer<=0 && shake_enabled && shake>0) render_camera+=round(sin(tick*2.4)*min(shake,7));
