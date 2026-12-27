if(!instance_exists(g)) exit;
if(g.mode!="play" && g.mode!="pause" && g.mode!="dead") exit;
var _p=g.player;
draw_set_alpha(1);draw_set_halign(fa_left);draw_set_valign(fa_top);
if(show_player) {
 var _x=player_x;var _y=player_y;
 panel(_x,_y,player_width,player_height,red);
 draw_set_font(g.font_small);ag_text(_x+14,_y+9,"RED",amber);
 ag_text(_x+65,_y+9,_p.mech?"MECHA LINK":"SIGNAL ONLINE",muted_text);
 ag_text(_x+14,_y+31,"HP",muted_text);
 draw_set_halign(fa_right);ag_text(_x+player_width-14,_y+31,string(ceil(_p.hp))+" / "+string(_p.hpmax),paper);draw_set_halign(fa_left);
 meter(_x+14,_y+49,player_width-28,9,_p.hp/max(1,_p.hpmax),hp_display/max(1,_p.hpmax),red);
 ag_text(_x+14,_y+65,"ENERGY",muted_text);
 meter(_x+73,_y+69,player_width-87,5,_p.energy/100,energy_display/100,cyan);
 ag_text(_x+14,_y+90,"SCORE "+string(g.score),paper);
 draw_set_halign(fa_right);ag_text(_x+player_width-14,_y+90,"RESCUE "+string(g.rescues),amber);draw_set_halign(fa_left);
 if(_p.hp<=_p.hpmax*0.25) {draw_set_alpha(0.62+0.16*sin(g.tick*0.12));draw_set_colour(red);draw_rectangle(_x-2,_y-2,_x+player_width+2,_y+player_height+2,true);draw_set_alpha(1);}
}
if(show_mission) {
 var _x=mission_x;var _y=mission_y;
 panel(_x,_y,mission_width,mission_height,amber);
 draw_set_font(g.font_small);ag_text(_x+14,_y+9,"OPERATION / 0"+string(g.stage),amber);
 draw_set_font(g.font_main);ag_text(_x+14,_y+28,mission_titles[g.stage],paper);
 draw_set_font(g.font_small);ag_text(_x+14,_y+53,g.boss_active?"교전 중 · 공격 예고를 주시하세요":mission_objectives[g.stage],g.boss_active?red:muted_text);
 var _pr=clamp(_p.px/max(1,g.world_w-1100),0,1);
 meter(_x+14,_y+77,mission_width-28,4,_pr,_pr,amber);
 if(g.stage<4) for(var _cp=1;_cp<=2;_cp++) {
  var _mark=_x+14+clamp((_cp*1400+50)/max(1,g.world_w-1100),0,1)*(mission_width-28);
  ag_box(_mark-1,_y+75,3,8,g.checkpoint_index>=_cp?cyan:muted_text);
 }
}
if(show_boss && g.boss_active && instance_exists(g.boss)) {
 var _b=g.boss;var _x=boss_x;var _y=boss_y;
 if(sprite_exists(ui_boss)) draw_sprite_stretched(ui_boss,0,_x,_y,boss_width,boss_height); else panel(_x,_y,boss_width,boss_height,red);
 draw_set_font(g.font_small);ag_text(_x+14,_y+8,(g.stage==4 && _b.phase==2)?"THE LAST HERO / 마지막 영웅":boss_names[g.stage],amber);
 draw_set_halign(fa_right);ag_text(_x+boss_width-14,_y+8,"PHASE 0"+string(_b.phase),muted_text);draw_set_halign(fa_left);
 meter(_x+14,_y+29,boss_width-28,6,_b.hp/max(1,_b.maxhp),boss_display,red);
}
if(g.mode=="play" && !g.boss_active && intro_ticks>0) {
 var _fade=clamp(min((132-intro_ticks)/12,intro_ticks/24),0,1);
 var _iy=113-round((1-_fade)*8);
 draw_set_alpha(_fade*0.88);ag_box(318,_iy,324,54,ink);
 draw_set_alpha(_fade);ag_box(318,_iy,324,1,amber);ag_box(318,_iy,3,54,amber);
 draw_set_halign(fa_center);draw_set_font(g.font_small);ag_text(480,_iy+7,"OPERATION 0"+string(g.stage)+" / 작전 개시",amber);
 draw_set_font(g.font_main);ag_text(480,_iy+25,mission_titles[g.stage],paper);
 draw_set_halign(fa_left);draw_set_alpha(1);
}
if(g.mode=="play" && g.stage==1 && training_step>=0) {
 var _heads=["A / D   이동","SPACE   점프","우클릭   웹 연결","우클릭 놓기   웹 도약","좌클릭   사격","기본 훈련 완료"];
 var _hints=["오른쪽으로 몇 걸음 이동하세요.","지상에서 SPACE를 눌러 점프하세요.","파란 고리를 조준하고 우클릭을 누른 채 유지하세요.","D로 가속한 다음 우클릭을 놓으세요. W로 줄을 감을 수 있어요.","마우스로 조준하고 좌클릭으로 한 발 쏘세요.","공중 발판에서 시민을 구조하세요. E는 근접 공격입니다."];
 var _tx=234;var _ty=351;
 draw_set_alpha(0.96);ag_box(_tx,_ty,492,76,ink);draw_set_alpha(1);
 ag_box(_tx,_ty,492,1,edge);ag_box(_tx,_ty,3,76,cyan);
 draw_set_font(g.font_small);ag_text(_tx+16,_ty+7,training_step==5?"현장 훈련 / 완료":"현장 훈련 / 0"+string(training_step+1)+" · 05",cyan);
 draw_set_halign(fa_right);ag_text(_tx+476,_ty+7,"F1  닫기",muted_text);draw_set_halign(fa_left);
 draw_set_font(g.font_main);ag_text(_tx+16,_ty+26,_heads[training_step],paper);
 draw_set_font(g.font_small);ag_text(_tx+16,_ty+51,_hints[training_step],paper);
 for(var _i=0;_i<5;_i++) ag_box(_tx+16+_i*92,_ty+74,86,2,_i<=training_step?cyan:edge);
}
if(show_notifications && g.msg_timer>0) {
 draw_set_font(g.font_small);
 var _w=min(900,max(260,string_width(g.msg)+40));
 draw_set_alpha(min(0.96,g.msg_timer/20));ag_box(480-_w/2,notice_y,_w,31,ink);draw_set_alpha(1);
 ag_box(480-_w/2,notice_y,2,31,cyan);draw_set_halign(fa_center);ag_text(480,notice_y+8,g.msg,paper);draw_set_halign(fa_left);
}
if(show_controls) {
 draw_set_alpha(panel_opacity);ag_box(20,controls_y-7,920,34,ink);draw_set_alpha(1);
 ag_box(20,controls_y-7,920,1,edge);
 keycap(31,controls_y,"A/D","이동",35,false);
 keycap(133,controls_y,"SPACE","점프",53,false);
 keycap(259,controls_y,"RMB","웹 유지",38,_p.rope);
 keycap(354,controls_y,"LMB","사격",38,false);
 keycap(461,controls_y,"E","근접",23,false);
 var _assist=g.stage<2?"미해금":(_p.assist_cd>0?string(ceil(_p.assist_cd/60))+"초":"지원 준비");
 keycap(550,controls_y,"Q",_assist,23,g.stage>=2 && _p.assist_cd<=0);
 if(g.stage>=2) {var _r=1-_p.assist_cd/900;ag_box(550,controls_y+21,112,2,edge);ag_box(550,controls_y+21,112*clamp(_r,0,1),2,cyan);}
 keycap(713,controls_y,"ESC","일시정지",35,false);
 draw_set_halign(fa_right);draw_set_font(g.font_small);ag_text(925,controls_y+2,g.muted?"M / OFF":"M / ON",muted_text);draw_set_halign(fa_left);
}
draw_set_alpha(1);draw_set_colour(c_white);draw_set_font(g.font_main);
