/// EDITOR: configurable variables are in Object > Variable Definitions.
/// HUD SETTINGS — change all combat interface placement and colors here.
/// Read-only observer: NEVER changes player HP, energy, cooldowns or score.
g=instance_find(Obj_game,0);

player_width=300;player_height=112;
mission_width=286;mission_height=94;
boss_width=428;boss_height=46;


ui_panel=sprite_add(working_directory+"assetpack/08_ui/ui_panel_red.png",1,false,false,0,0);
ui_mission=sprite_add(working_directory+"assetpack/08_ui/ui_mission_amber.png",1,false,false,0,0);
ui_boss=sprite_add(working_directory+"assetpack/08_ui/ui_boss_red.png",1,false,false,0,0);
ui_meter_frame=sprite_add(working_directory+"assetpack/08_ui/ui_meter_frame_red.png",1,false,false,0,0);
ui_meter_hp=sprite_add(working_directory+"assetpack/08_ui/ui_meter_fill_red.png",1,false,false,0,0);
ui_meter_energy=sprite_add(working_directory+"assetpack/08_ui/ui_meter_fill_cyan.png",1,false,false,0,0);
ink=make_color_rgb(11,18,32);edge=make_color_rgb(53,67,84);
muted_text=make_color_rgb(155,174,193);paper=make_color_rgb(232,237,242);
red=make_color_rgb(232,73,82);amber=make_color_rgb(245,188,104);cyan=make_color_rgb(96,196,214);
hp_display=g.player.hp;energy_display=g.player.energy;boss_display=1;
last_boss=noone;last_phase=-1;
mission_titles=["","도심의 마지막 신호","폐허 구역 구조 작전","게이트 외곽 돌파","마지막 영웅"];
mission_objectives=["","침공 괴수를 저지하라","블랙과 시민을 구출하라","게이트까지 진입하라","검은 메카를 저지하라"];
boss_names=["","ASH TITAN / 재의 거신","WARDEN / 감찰관","NULL HUNTER / 공허 추적자","MIRROR RED / 붉은 잔영"];
panel = function(_x,_y,_w,_h,_accent) {
 draw_set_alpha(panel_opacity);
 var _art=(_accent==amber)?ui_mission:ui_panel;
 if(sprite_exists(_art)) draw_sprite_stretched(_art,0,_x,_y,_w,_h); else {ag_box(_x,_y,_w,_h,ink);draw_set_colour(edge);draw_rectangle(_x,_y,_x+_w,_y+_h,true);ag_box(_x,_y,3,_h,_accent);}
 draw_set_alpha(1);
};
meter = function(_x,_y,_w,_h,_ratio,_ghost,_accent) {
 ag_box(_x,_y,_w,_h,make_color_rgb(22,31,45));
 var _fill=(_accent==cyan)?ui_meter_energy:ui_meter_hp;
 if(sprite_exists(ui_meter_frame)) draw_sprite_stretched(ui_meter_frame,0,_x-2,_y-3,_w+4,_h+6);
 if(sprite_exists(_fill)) draw_sprite_part_ext(_fill,0,0,0,max(1,sprite_get_width(_fill)*clamp(_ratio,0,1)),sprite_get_height(_fill),_x,_y,_w/sprite_get_width(_fill),_h/sprite_get_height(_fill),c_white,1);
 else ag_box(_x,_y,_w*clamp(_ratio,0,1),_h,_accent);
 for(var _j=1;_j<10;_j++) ag_box(_x+floor(_w*_j/10),_y,1,_h,ink);
};
keycap = function(_x,_y,_key,_label,_w,_active) {
 var _c=_active?cyan:muted_text;
 ag_box(_x,_y,_w,19,make_color_rgb(31,43,58));
 draw_set_colour(edge);draw_rectangle(_x,_y,_x+_w,_y+19,true);
 draw_set_font(g.font_small);ag_text(_x+5,_y+2,_key,paper);
 ag_text(_x+_w+6,_y+2,_label,_c);
};

intro_stage=0;intro_ticks=0;

// Tutorial state is local to the HUD and never blocks gameplay.
training_step=-1;training_ticks=0;training_started=false;
