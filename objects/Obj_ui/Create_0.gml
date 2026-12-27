/// Screen UI: menu / dialogue / pause / results. Combat HUD is Obj_hud.
g=instance_find(Obj_game,0);
ui_btn_normal=sprite_add(working_directory+"assetpack/08_ui/ui_button_normal_red.png",1,false,false,0,0);
ui_btn_hover=sprite_add(working_directory+"assetpack/08_ui/ui_button_hover_red.png",1,false,false,0,0);
ui_btn_disabled=sprite_add(working_directory+"assetpack/08_ui/ui_button_disabled_red.png",1,false,false,0,0);
ui_reticle=sprite_add(working_directory+"assetpack/08_ui/ui_reticle_amber.png",1,false,false,0,0);
ui_dialogue=sprite_add(working_directory+"assetpack/08_ui/ui_dialogue_red.png",1,false,false,0,0);
menu_index=0;hover_index=-1;last_mode="";input_lock=0;
previous_mouse_x=device_mouse_x_to_gui(0);previous_mouse_y=device_mouse_y_to_gui(0);
title_art=sprite_add(working_directory+"AFTERGLOW_HERO_title_no_menu.png",1,false,false,0,0);
ink=make_color_rgb(11,18,32);edge=make_color_rgb(53,67,84);
muted_text=make_color_rgb(155,174,193);paper=make_color_rgb(232,237,242);
red=make_color_rgb(232,73,82);amber=make_color_rgb(245,188,104);cyan=make_color_rgb(96,196,214);
buttons=[];
button = function(_x,_y,_w,_label,_hint,_enabled,_action) {
 return {xx:_x,yy:_y,ww:_w,hh:45,label:_label,hint:_hint,enabled:_enabled,action:_action};
};
activate = function(_action) {
 g.ag_sfx(g.snd_ui_confirm,0.72,2);
 switch(_action) {
 case "new":g.score=0;g.rescues=0;g.kills=0;g.deaths=0;g.play_frames=0;g.ag_story(0);break;
 case "continue":if(g.save_exists) g.ag_load();break;
 case "resume":g.mode="play";break;
 case "retry":var _d=g.deaths;var _f=g.play_frames;g.ag_load();g.deaths=_d;g.play_frames=_f;g.ag_save();break;
 case "title":if(g.mode=="pause") g.ag_save();g.mode="title";break;
 }
 input_lock=2;
};
render_button = function(_i) {
 var _b=buttons[_i];var _sel=menu_index==_i && _b.enabled;
 draw_set_alpha(_b.enabled?1:0.48);
 var _btn=(!_b.enabled)?ui_btn_disabled:(_sel?ui_btn_hover:ui_btn_normal);
 if(sprite_exists(_btn)) draw_sprite_stretched(_btn,0,_b.xx,_b.yy,_b.ww,_b.hh);
 else {ag_box(_b.xx,_b.yy,_b.ww,_b.hh,_sel?make_color_rgb(70,36,44):make_color_rgb(16,26,40));draw_set_colour(_sel?red:edge);draw_rectangle(_b.xx,_b.yy,_b.xx+_b.ww,_b.yy+_b.hh,true);if(_sel) ag_box(_b.xx,_b.yy,3,_b.hh,red);}
 if(_sel) {
  ag_box(_b.xx,_b.yy,3,_b.hh,amber);
  ag_box(_b.xx+4,_b.yy+_b.hh-2,(_b.ww-8)*(0.26+0.12*sin(g.tick*0.1)),1,amber);
 }
 draw_set_font(g.font_main);ag_text(_b.xx+17,_b.yy+11,_b.label,_b.enabled?paper:muted_text);
 draw_set_halign(fa_right);draw_set_font(g.font_small);ag_text(_b.xx+_b.ww-16,_b.yy+14,_b.hint,_sel?amber:muted_text);draw_set_halign(fa_left);
 draw_set_alpha(1);
};

comms_names=["BLACK","BLUE","YELLOW","GREEN","크로마","또 다른 RED"];
comms_art=[];
var _files=["black","blue","yellow","green","chroma","other_red"];
for(var _i=0;_i<array_length(_files);_i++) array_push(comms_art,sprite_add(working_directory+"comms_"+_files[_i]+".png",1,false,false,0,0));
