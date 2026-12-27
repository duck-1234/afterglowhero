/// EDITOR: configurable variables are in Object > Variable Definitions.
g=instance_find(Obj_game,0);
  
 
px=110;py=466;vx=0;vy=0;face=1;hp=120;hpmax=120;energy=100;
ifr=0;shoot_cd=0;melee_cd=0;melee_anim=0;assist_cd=0;
coyote=0;jump_buffer=0;drop_timer=0;grounded=false;
web_launch=0;web_used=false;landing_anim=0;
training_jump=false;training_release=false;training_shot=false;
rope=false;rope_x=0;rope_y=0;rope_len=100;mech=false;hurt_flash=0;
ag_hurt = function(_damage,_from) {

    if(ifr>0 || g.mode!="play") return;
    g.ag_sfx(g.snd_hit,0.78,2);
    hp=max(0,hp-_damage); ifr=invulnerability_frames; hurt_flash=10; g.shake=8;
    vx=sign(px-_from)*6; vy=-5; rope=false; web_launch=0;
    g.ag_effect(px,py-30,g.col_red,8);
    g.ag_sprite_effect(px,py-30,g.spr_fx_impact_red,0.48,0);
    if(hp<=0) {g.mode="dead"; g.deaths++;}

};
ag_actor = function(_x,_y,_colour,_scale,_flip) {

    // Original sprites have different canvas dimensions; normalize around their opaque bounds.
    var _running=(abs(vx)>0.8 && grounded && _colour==c_white && _scale<2);
    var _action=(!_running && _colour==c_white && _scale<2 && (landing_anim>0 || rope || web_launch>0 || !grounded));
    var _spr=_running?Spr_afterglow_run:((_action)?Spr_player_action:Spr_player_idle);
    var _fr=0;
    if(_running) _fr=floor(g.tick/6);
    else if(_action) _fr=(landing_anim>0)?2:((rope || web_launch>0)?1:0);
    else _fr=floor(g.tick/22);
    var _display_scale=_action?_scale*1.6:_scale;
    var _left=sprite_get_bbox_left(_spr);var _top=sprite_get_bbox_top(_spr);
    var _ww=sprite_get_bbox_right(_spr)-_left+1;var _hh=sprite_get_bbox_bottom(_spr)-_top+1;
    var _sy=(64*_display_scale)/max(1,_hh);var _sx=_sy*_flip;
    // draw_sprite_part_ext draws from the cropped part's top left, respecting signed scale.
    draw_sprite_part_ext(_spr,_fr,_left,_top,_ww,_hh,_x-(_ww*_sx)*0.5,_y-64*_display_scale,_sx,_sy,_colour,1);

};

web_target = function(_aimx,_aimy) {
    var _best=180;var _result=-1;
    for(var _i=0;_i<array_length(g.anchors);_i++) {
        var _anchor=g.anchors[_i];
        var _d=point_distance(_aimx,_aimy,_anchor.xx,_anchor.yy);
        if(_d<_best && point_distance(px,py-28,_anchor.xx,_anchor.yy)<680) {_best=_d;_result=_i;}
    }
    // Forgiving first connection, restricted to the opening anchor.
    if(_result<0 && g.stage==1 && !web_used && px<420) {
        for(var _j=0;_j<array_length(g.anchors);_j++) {
            var _a=g.anchors[_j];
            if(_a.xx==350 && px<_a.xx+50 && point_distance(px,py-28,_a.xx,_a.yy)<360) return _j;
        }
    }
    return _result;
};



