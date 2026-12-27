if(g.mode!="play" && g.mode!="pause" && g.mode!="dead") exit;
var _camera=g.render_camera;
var _draw_x=xx-_camera;
var _draw_y=yy+sin(g.tick*0.08)*3;
var _spr=(kind==1)?g.spr_pickup_rescue:g.spr_pickup_health;
if(sprite_exists(_spr)) draw_sprite(_spr,(g.tick div 7) mod 6,_draw_x,_draw_y);
else if(kind==1) {
    draw_set_colour(g.col_gold);draw_circle(_draw_x,_draw_y-7,13,false);draw_set_colour(c_white);draw_circle(_draw_x,_draw_y-7,8,false);
    ag_box(_draw_x-3,_draw_y-18,6,22,g.col_gold);ag_box(_draw_x-11,_draw_y-11,22,6,g.col_gold);
} else {
    draw_set_colour(make_color_rgb(34,92,109));draw_circle(_draw_x,_draw_y,12,false);draw_set_colour(g.col_blue);draw_circle(_draw_x,_draw_y,8,false);
    ag_box(_draw_x-2,_draw_y-7,4,14,c_white);ag_box(_draw_x-7,_draw_y-2,14,4,c_white);
}