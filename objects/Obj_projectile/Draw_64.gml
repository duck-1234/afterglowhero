if(g.mode!="play" && g.mode!="pause" && g.mode!="dead") exit;
var _camera=g.render_camera;
var b=id;var _x=b.xx-_camera;
var _spr=(b.team==0)?g.spr_projectile_hero:g.spr_projectile_enemy;
if(b.shot_spr>=0 && sprite_exists(b.shot_spr)) _spr=b.shot_spr;
var _colour=(b.team==0)?g.col_gold:g.col_red;
draw_set_colour(_colour);draw_set_alpha(0.28);
draw_line_width(b.prev_x-_camera,b.prev_y,b.xx-_camera,b.yy,2);
draw_set_alpha(1);
if(sprite_exists(_spr)) draw_sprite_ext(_spr,(g.tick div 3) mod sprite_get_number(_spr),_x,b.yy,1,1,point_direction(0,0,b.dx,b.dy),c_white,1);
else {var _colour=(b.team==0)?g.col_gold:g.col_red;draw_set_alpha(0.2);draw_set_colour(_colour);draw_circle(_x,b.yy,b.rr+6,false);draw_set_alpha(1);draw_circle_colour(_x,b.yy,b.rr,_colour,c_white,false);draw_set_colour(c_white);draw_circle(_x,b.yy,max(1,b.rr*0.35),false);}
draw_set_alpha(1);
