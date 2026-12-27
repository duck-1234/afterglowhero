if(!instance_exists(g)) exit;
draw_set_alpha(1);draw_set_halign(fa_left);draw_set_valign(fa_top);draw_set_font(g.font_main);
switch(g.mode) {
case "title":
 if(sprite_exists(title_art)) draw_sprite_stretched(title_art,0,0,0,960,540);else g.ag_background(1,0);
 // The supplied title art already contains the logo and hero; reserve its lower-left area for menu controls.
 draw_set_alpha(0.93);ag_box(48,267,386,188,ink);draw_set_alpha(1);
 ag_box(48,267,386,1,edge);ag_box(48,267,48,2,red);
 draw_set_font(g.font_small);ag_text(64,281,"01 / CAMPAIGN",amber);
 for(var _i=0;_i<array_length(buttons);_i++) render_button(_i);
 draw_set_font(g.font_small);ag_text(64,431,"체크포인트 자동 저장 · 키보드 / 마우스 지원",muted_text);
 ag_box(64,475,832,1,edge);ag_text(64,491,"AFTERGLOW / CAMPAIGN ARCHIVE",muted_text);
 draw_set_halign(fa_right);ag_text(896,491,g.muted?"M  사운드 꺼짐":"M  사운드 켜짐",amber);draw_set_halign(fa_left);

 break;
case "story":
 if(array_length(g.scene_images)>g.scene_index) {
  var _spr=g.scene_images[g.scene_index];var _sc=max(960/sprite_get_width(_spr),540/sprite_get_height(_spr))*(1+0.045*clamp(g.scene_age/210,0,1));
  draw_sprite_ext(_spr,0,480-sprite_get_width(_spr)*_sc/2,270-sprite_get_height(_spr)*_sc/2,_sc,_sc,0,c_white,1);
 } else {g.ag_background(clamp(g.scene_next,1,4),g.scene_index*130+min(g.scene_age,180)*0.25);
  draw_set_alpha(0.36);ag_box(0,0,960,540,ink);draw_set_alpha(1);
  draw_set_font(g.font_heading);ag_text(48,112,g.scene_next==5?"SIGNAL RESTORED":"OPERATION 0"+string(g.scene_next),paper);
  draw_set_font(g.font_small);ag_text(49,155,"AFTERGLOW / SECURE CHANNEL",amber);
  var _speaker=g.scene_lines[g.scene_index][0];
  var _portrait=-1;var _channel=0;
  for(var _ci=0;_ci<array_length(comms_names);_ci++) if(string_pos(comms_names[_ci],_speaker)>0) {_portrait=comms_art[_ci];_channel=_ci;break;}
  if(sprite_exists(_portrait)) {
   var _pal=[make_color_rgb(170,129,235),cyan,amber,make_color_rgb(114,217,153),paper,red];
   var _tone=_pal[_channel];
   var _reveal=clamp(g.scene_age/16,0,1);
   var _slide=round(14*(1-_reveal)*(1-_reveal));
   var _px=654+_slide;var _py=76;
   draw_set_alpha(0.34);ag_box(_px+8,_py+8,252,252,c_black);draw_set_alpha(1);
   ag_box(_px,_py,252,252,ink);
   draw_sprite_stretched(_portrait,0,_px+10,_py+10,232,232);
   draw_set_alpha(0.17);ag_box(_px+10,_py+10+((g.scene_age*3) mod 230),232,2,_tone);draw_set_alpha(1);
   ag_box(_px,_py,38,2,_tone);ag_box(_px,_py,2,32,_tone);
   ag_box(_px+214,_py+250,38,2,_tone);ag_box(_px+250,_py+220,2,32,_tone);
   ag_box(_px+10,_py+214,232,28,ink);
   draw_set_font(g.font_small);ag_text(_px+19,_py+220,"LIVE / "+string(_channel+1),_tone);
   for(var _v=0;_v<18;_v++) {
    var _vh=3+round(10*abs(sin(g.scene_age*0.13+_v*1.62)));
    ag_box(_px+116+_v*6,_py+228-_vh/2,2,_vh,_tone);
   }
  } else if(string_pos("RED",_speaker)>0 || _speaker=="A씨") g.ag_actor(758,320,c_white,2.2,-1);}
 draw_set_alpha(0.52*(1-clamp(g.scene_age/14,0,1)));ag_box(0,0,960,540,ink);
 draw_set_alpha(0.95);ag_box(0,0,960,58,ink);ag_box(32,338,896,190,ink);draw_set_alpha(1);
 ag_box(0,0,960,2,red);ag_box(32,24,3,13,red);draw_set_font(g.font_small);ag_text(46,24,g.scene_next==1?"ARCHIVE / PROLOGUE":"FIELD COMMS / MISSION BRIEFING",amber);
 draw_set_halign(fa_right);ag_text(926,24,string(g.scene_index+1)+" / "+string(array_length(g.scene_lines)),muted_text);draw_set_halign(fa_left);
 var _total=array_length(g.scene_lines);
 for(var _beat=0;_beat<_total;_beat++) ag_box(32+_beat*(896/_total),57,896/_total-4,2,_beat==g.scene_index?amber:(_beat<g.scene_index?cyan:edge));
 ag_box(32,338,896,1,edge);ag_box(32,338,78,2,red);ag_box(56,487,848,1,edge);
 draw_set_font(g.font_heading);ag_text(56,354,g.scene_lines[g.scene_index][0],amber);
 draw_set_font(g.font_main);ag_text_ext(56,396,g.scene_lines[g.scene_index][1],26,848,paper);
 draw_set_font(g.font_small);ag_text(56,500,"ENTER / SPACE   다음 신호",cyan);
 draw_set_halign(fa_right);ag_text(904,500,"TAB 길게   장면 건너뛰기",muted_text);draw_set_halign(fa_left);
 if(g.skip_hold>0) {ag_box(740,526,172,2,edge);ag_box(740,526,172*clamp(g.skip_hold/36,0,1),2,amber);}
 break;
case "pause":case "dead":
 draw_set_alpha(0.84);ag_box(0,0,960,540,ink);draw_set_alpha(1);
 ag_box(292,140,376,251,make_color_rgb(15,24,38));draw_set_colour(edge);draw_rectangle(292,140,668,391,true);ag_box(292,140,376,3,g.mode=="dead"?red:amber);
 draw_set_halign(fa_center);draw_set_font(g.font_small);ag_text(480,163,g.mode=="dead"?"SIGNAL LOST":"OPERATION ON HOLD",g.mode=="dead"?red:amber);
 draw_set_font(g.font_heading);ag_text(480,191,g.mode=="dead"?"아직, 끝나지 않았다":"작전 일시정지",paper);draw_set_halign(fa_left);
 for(var _i=0;_i<array_length(buttons);_i++) render_button(_i);
 draw_set_halign(fa_center);draw_set_font(g.font_small);ag_text(480,370,"다시 응답할 순간을 기다립니다.",muted_text);draw_set_halign(fa_left);
 if(g.mode=="pause") {
  ag_box(292,399,376,39,ink);ag_box(292,399,376,1,edge);
  ag_text(309,411,"F2  음악 "+string(g.music_level*25)+"%",cyan);
  draw_set_halign(fa_right);ag_text(651,411,g.shake_enabled?"F3  흔들림 켜짐":"F3  흔들림 꺼짐",amber);draw_set_halign(fa_left);
 }
 break;
case "ending":
 if(sprite_exists(title_art)) draw_sprite_stretched(title_art,0,0,0,960,540);else g.ag_background(1,0);
 draw_set_alpha(0.87);ag_box(0,0,960,540,ink);draw_set_alpha(1);
 draw_set_halign(fa_center);draw_set_font(g.font_small);ag_text(480,72,"MISSION COMPLETE / ALL SIGNALS CONNECTED",amber);
 draw_set_font(g.font_title);ag_text(480,119,"THE SIGNAL GOES ON",paper);
 draw_set_font(g.font_main);ag_text(480,178,"영웅은, 누군가에게 응답하는 순간에 존재한다.",paper);
 draw_set_font(g.font_small);
 var _labels=["점수","구조","처치"];
 var _values=[string(g.score),string(g.rescues)+"명",string(g.kills)];
 for(var _i=0;_i<3;_i++) {
  var _cx=258+_i*152;
  ag_box(_cx,_i==1?239:243,140,63,ink);ag_box(_cx,_i==1?239:243,140,1,_i==1?amber:edge);
  draw_set_font(g.font_small);ag_text(_cx+70,252,_labels[_i],muted_text);
  draw_set_font(g.font_main);ag_text(_cx+70,273,_values[_i],_i==1?amber:paper);
 }
 draw_set_font(g.font_small);ag_text(480,326,"작전 시간  "+string(floor(g.play_frames/3600))+"분 "+string(floor(g.play_frames/60) mod 60)+"초     재출동  "+string(g.deaths)+"회",muted_text);
 ag_box(260,352,440,1,edge);ag_text(480,377,"잊힌 이름들, 이어지는 다섯 개의 신호.",amber);draw_set_halign(fa_left);
 for(var _i=0;_i<array_length(buttons);_i++) render_button(_i);
 break;
}
// Cursor is screen UI, not HUD. Gameplay crosshair and menu pointer are distinct.
var _mx=device_mouse_x_to_gui(0);var _my=device_mouse_y_to_gui(0);
if(g.mode=="play") {
 if(sprite_exists(ui_reticle)) draw_sprite(ui_reticle,0,_mx-16,_my-16); else {draw_set_colour(amber);draw_circle(_mx,_my,6,true);draw_line(_mx-11,_my,_mx-4,_my);draw_line(_mx+4,_my,_mx+11,_my);draw_line(_mx,_my-11,_mx,_my-4);draw_line(_mx,_my+4,_mx,_my+11);}
} else {
 draw_set_colour(paper);draw_triangle(_mx,_my,_mx+3,_my+15,_mx+11,_my+10,false);
}
draw_set_alpha(1);draw_set_colour(c_white);draw_set_halign(fa_left);
