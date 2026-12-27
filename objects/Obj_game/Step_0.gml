tick++;
msg_timer=max(0,msg_timer-1);shake=max(0,shake-0.5);

switch(mode) {
    case "title":break;
    case "story":
        scene_age++;
        if(scene_age>10 && (keyboard_check_pressed(vk_enter)||keyboard_check_pressed(vk_space))) {ag_sfx_limited("story_advance",snd_ui_confirm,3,0.36,3);scene_index++;scene_age=0;}
        skip_hold=keyboard_check(vk_tab)?skip_hold+1:0;
        if(skip_hold>=36) {ag_sfx_limited("story_skip",snd_ui_confirm,3,0.36,3);scene_index=array_length(scene_lines);}
        if(scene_index>=array_length(scene_lines)) {
            if(scene_next==5) {mode="ending";ag_sfx(snd_win,1,3);}
            else {ag_stage(scene_next);ag_save();}
        }
        break;
    case "play":
        if(keyboard_check_pressed(vk_escape)) mode="pause";
        break;
    case "pause":
        if(keyboard_check_pressed(vk_f2)) {music_level=(music_level+1) mod 5;if(music_voice>=0) audio_sound_gain(music_voice,music_level/4,100);save_presentation();}
        if(keyboard_check_pressed(vk_f3)) {shake_enabled=!shake_enabled;save_presentation();}
        break;
    case "dead":break;
    case "ending":break;
}
if(keyboard_check_pressed(ord("M"))) {muted=!muted;audio_master_gain(muted?0:0.55);if(!muted) ag_sfx(snd_ui_confirm,0.45,3);}
