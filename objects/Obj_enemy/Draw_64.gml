if(g.mode!="play" && g.mode!="pause" && g.mode!="dead") exit;
var e=id;var _sx=xx-g.render_camera;if(_sx< -120||_sx>1080) exit;
var _dir=sign(g.player.px-e.xx);if(_dir==0)_dir=1;
// Original sprite enemies and newly imported animation sheets share one render path.
{
    var _spr=Spr_enemy_melee;
    var _tint=c_white;
    var _height=58;
    switch(e.kind) {
    case 0: _spr=Spr_enemy_melee; break;
    case 1: _spr=Spr_enemy_ranged; break;
    case 2: _spr=Spr_enemy_drone; _height=52; break;
    default: _spr=g.spr_enemy_custom[e.kind-3]; _height=(e.kind==3)?62:((e.kind==5)?58:60); break;
    }
    var _frame=0;
    if(e.kind<=2) _frame=floor(g.tick/8+e.age/100) mod sprite_get_number(_spr);
    else if(e.kind==3) _frame=floor(e.age/10) mod 6;
    else if(e.kind==4) {
        _frame=(e.cd<24)?clamp(1+floor((24-e.cd)/5),1,5):((e.age div 24 mod 2==0)?0:7);
    } else if(e.kind==5) {
        _frame=(e.cd<32)?clamp(3+floor((32-e.cd)/8),3,6):(e.age div 16 mod 3);
    } else if(e.kind==6) {
        _frame=(e.dash>0)?(2+clamp(floor((16-e.dash)/4),0,3)):((e.age div 8 mod 3==2)?7:(e.age div 8 mod 3));
    }
    var _scale=_height/max(1,sprite_get_height(_spr));
    if(e.hit>0) _tint=g.col_gold;
    if(e.kind==2 || e.kind==5) {
        draw_set_alpha(0.26+0.12*sin(g.tick*0.18+e.age/30));
        draw_set_colour((e.kind==5)?make_color_rgb(83,223,255):g.col_blue);
        draw_circle(_sx,e.yy-24,20,false);draw_set_alpha(1);
    }
    if(e.kind==4 && e.cd<30) {
        draw_set_alpha(0.24+0.14*sin(g.tick*0.25+e.age/20));
        draw_set_colour(make_color_rgb(255,116,66));draw_circle(_sx,e.yy-30,25,false);draw_set_alpha(1);
    }
    if(e.kind==6 && e.dash>0) {
        draw_set_alpha(0.28);draw_set_colour(make_color_rgb(160,91,255));
        draw_sprite_ext(_spr,_frame,_sx-e.dashdir*20,e.yy,_scale*_dir,_scale,0,c_white,0.45);
        draw_set_alpha(1);
    }
    var _render_dir=(e.kind==3)?-_dir:_dir; // Rustguard art faces left by default, opposite to the other enemy sprites.
    draw_sprite_ext(_spr,_frame,_sx,e.yy,_scale*_render_dir,_scale,0,_tint,1);
}
if(e.hp<e.maxhp) ag_bar(_sx-24,e.yy-68,48,4,e.hp,e.maxhp,g.col_red);
