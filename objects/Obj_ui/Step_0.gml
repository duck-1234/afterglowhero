input_lock=max(0,input_lock-1);
if(last_mode!=g.mode) {last_mode=g.mode;menu_index=0;input_lock=2;}
buttons=[];
switch(g.mode) {
case "title":
 array_push(buttons,button(64,305,350,"새 이야기","ENTER",true,"new"));
 array_push(buttons,button(64,361,350,"체크포인트 이어하기",g.save_exists?"C":"저장 없음",g.save_exists,"continue"));break;
case "pause":
 array_push(buttons,button(320,254,320,"작전 계속하기","ESC",true,"resume"));
 array_push(buttons,button(320,310,320,"저장 후 타이틀로","T",true,"title"));break;
case "dead":
 array_push(buttons,button(320,254,320,"체크포인트 재출동","R",true,"retry"));
 array_push(buttons,button(320,310,320,"타이틀로","T",true,"title"));break;
case "ending":array_push(buttons,button(320,432,320,"다시 신호를 기다리며","ENTER",true,"title"));break;
}
var _mx=device_mouse_x_to_gui(0);var _my=device_mouse_y_to_gui(0);var _old_menu=menu_index;
var _moved=abs(_mx-previous_mouse_x)+abs(_my-previous_mouse_y)>0.5;
previous_mouse_x=_mx;previous_mouse_y=_my;hover_index=-1;
for(var _i=0;_i<array_length(buttons);_i++) {
 var _b=buttons[_i];if(_mx>=_b.xx && _mx<=_b.xx+_b.ww && _my>=_b.yy && _my<=_b.yy+_b.hh && _b.enabled) {hover_index=_i;if(_moved) menu_index=_i;}
}
if(menu_index!=_old_menu) g.ag_sfx_limited("ui_move",g.snd_ui_move,2,0.38,3);
if(input_lock>0) exit;
var _num=array_length(buttons);
if(_num>0) {
 var _dir=keyboard_check_pressed(vk_down)-keyboard_check_pressed(vk_up);
 if(_dir!=0) {var _before_key=menu_index;repeat(_num) {menu_index=(menu_index+_dir+_num) mod _num;if(buttons[menu_index].enabled) break;}if(menu_index!=_before_key) g.ag_sfx_limited("ui_move",g.snd_ui_move,2,0.38,3);}
 if(mouse_check_button_pressed(mb_left) && hover_index>=0) {activate(buttons[hover_index].action);exit;}
 if(keyboard_check_pressed(vk_enter)) {if(buttons[menu_index].enabled) activate(buttons[menu_index].action);exit;}
}
if(g.mode=="pause" && keyboard_check_pressed(vk_escape)) {activate("resume");exit;}
if(g.mode=="title" && keyboard_check_pressed(ord("C")) && g.save_exists) activate("continue");
else if(g.mode=="pause" && keyboard_check_pressed(ord("T"))) activate("title");
else if(g.mode=="dead") {
 if(keyboard_check_pressed(ord("R"))) activate("retry");
 else if(keyboard_check_pressed(ord("T"))) activate("title");
}
