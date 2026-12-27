if(g.mode!="play" && g.mode!="pause" && g.mode!="dead") exit;
if(fx_spr>=0) {
    var _fx_alpha=clamp(1-fx_frame/max(1,sprite_get_number(fx_spr)),0,1);
    draw_sprite_ext(fx_spr,floor(fx_frame),x-g.render_camera,y,fx_scale,fx_scale,fx_angle,c_white,_fx_alpha);
    exit;
}
draw_set_alpha(clamp(life/18,0,1));ag_box(x-g.render_camera,y,3,3,colour);draw_set_alpha(1);
