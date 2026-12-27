if(!instance_exists(g) || g.mode!="play") exit;


    g.play_frames++;
    web_launch=max(0,web_launch-1);
    landing_anim=max(0,landing_anim-1);

    ifr=max(0,ifr-1);shoot_cd=max(0,shoot_cd-1);melee_cd=max(0,melee_cd-1);
    melee_anim=max(0,melee_anim-1);assist_cd=max(0,assist_cd-1);drop_timer=max(0,drop_timer-1);
    hurt_flash=max(0,hurt_flash-1);energy=min(100,energy+energy_recovery);
    var _mx=device_mouse_x_to_gui(0)+g.render_camera;
    var _my=device_mouse_y_to_gui(0);
    var _input=keyboard_check(ord("D"))-keyboard_check(ord("A"));
    if(abs(_mx-px)>3) face=sign(_mx-px);
    if(grounded) coyote=7;else coyote=max(0,coyote-1);
    if(keyboard_check_pressed(vk_space)) jump_buffer=7;else jump_buffer=max(0,jump_buffer-1);
    if(keyboard_check(ord("S")) && keyboard_check_pressed(vk_space) && grounded && py<465) {drop_timer=15;py+=4;grounded=false;coyote=0;jump_buffer=0;}
    var _web_held=mouse_check_button(mb_right);
    if(rope && !_web_held) {
        rope=false;
        // Keep the existing release impulse; only the input changes.
        var _dir=(abs(vx)>=3)?sign(vx):((_input!=0)?_input:face);
        vx=_dir*max(9,abs(vx)*1.16);
        vy=min(vy,-7.8);
        web_launch=30;training_release=true;
        g.ag_effect(px,py-25,g.col_gold,9);
        g.ag_sfx(g.snd_web,0.62,2);
    } else if(!rope && _web_held && mouse_check_button_pressed(mb_right)) {
        var _idx=web_target(_mx,_my);
        if(_idx>=0) {
            web_used=true;web_launch=0;
            rope=true;rope_x=g.anchors[_idx].xx;rope_y=g.anchors[_idx].yy;
            rope_len=max(65,point_distance(px,py-28,rope_x,rope_y));
            if(grounded) {
                vy=-5;
                vx=clamp(vx+sign(rope_x-px)*3,-13,13);
            }
            g.ag_effect(rope_x,rope_y,g.col_blue,8);
            g.ag_sfx(g.snd_web,0.78,2);
        } else g.ag_notice("웹 고리를 조준하고 우클릭을 누르세요");
    }
    if(jump_buffer>0 && coyote>0 && !rope) {g.ag_sfx(g.snd_jump,0.82,1);vy=-jump_speed;training_jump=true;grounded=false;coyote=0;jump_buffer=0;}
    if(!keyboard_check(vk_space) && vy< -4 && !rope) vy+=0.38;
    if(rope) {
        vx+=_input*0.40;
        if(keyboard_check(vk_space)||keyboard_check(ord("W"))) rope_len=max(65,rope_len-((g.stage>=3)?4.2:3));
        if(keyboard_check(ord("S"))) rope_len=min(680,rope_len+3);
    } else vx=lerp(vx,_input*move_speed,grounded?0.30:((web_launch>0)?0.022:0.09));
    vx=clamp(vx,-13,13);vy=min(14,vy+gravity_force);
    var _oldy=py;px+=vx;py+=vy;
    if(rope) {
        var _dx=px-rope_x;var _dy=(py-28)-rope_y;var _len=max(1,sqrt(_dx*_dx+_dy*_dy));
        if(_len>rope_len) {
            var _nx=_dx/_len;var _ny=_dy/_len;
            px=rope_x+_nx*rope_len;py=rope_y+_ny*rope_len+28;
            var _radial=vx*_nx+vy*_ny;
            if(_radial>0) {vx-=_radial*_nx;vy-=_radial*_ny;}
        }
    }
    var _was_grounded=grounded;
    grounded=false;
    for(var k=0;k<array_length(g.platforms);k++) {
        var p=g.platforms[k];
        if(px+13>p.xx && px-13<p.xx+p.ww && _oldy<=p.yy+1 && py>=p.yy && vy>=0 && (!p.oneway || drop_timer<=0)) {py=p.yy;vy=0;grounded=true;web_launch=0;if(!_was_grounded) landing_anim=10;}
    }
    px=clamp(px,18,g.world_w-18);py=max(py,62);
    if(py>620) {g.ag_hurt(25,px-1);px=g.checkpoint;py=420;vx=0;vy=0;rope=false;web_launch=0;}
    if(g.boss_active || g.victory_timer>0) px=clamp(px,g.arena_left+18,g.arena_right-18);
    if(!g.boss_done && !g.boss_active && px>=g.arena_left+420 && g.camx>=g.arena_left) {
        var _entry=g.arena_left;
        px=max(px,_entry+18);
        if(g.checkpoint!=_entry) {
            g.checkpoint=_entry;g.checkpoint_score=g.score;g.checkpoint_rescues=g.rescues;g.checkpoint_kills=g.kills;g.ag_save();
        }
        g.boss_active=true;g.boss_intro=true;
       rope=false;web_launch=0;
        if(g.stage==1) {mech=true;hp=min(hpmax,hp+40);g.ag_sfx(g.snd_boss_phase,0.7,1);g.ag_notice("레드 메카 긴급 기동! 약점이 빛날 때 공격하세요");}
        else g.ag_notice("보스 조우 — 붉은 예고선을 피하세요");
    }
    // Two mid-stage checkpoint beacons. Saves resume at a cleared beacon, not arbitrary mid-combat state.
    if(g.stage<4 && !g.boss_active) {
        var _ci=min(2,max(0,floor((px-50)/1400)));
        if(_ci>g.checkpoint_index) {g.checkpoint_index=_ci;g.checkpoint=_ci*1400+50;g.checkpoint_score=g.score;g.checkpoint_rescues=g.rescues;g.checkpoint_kills=g.kills;hp=min(hpmax,hp+35);g.ag_save();g.ag_sfx(g.snd_checkpoint,0.72,2);g.ag_notice("체크포인트 저장 · 체력 회복");}
    }
    if(mouse_check_button(mb_left) && shoot_cd<=0 && energy>=5) {
        var _ang=point_direction(px,py-35,_mx,_my);
        var _muzzle_x=px+lengthdir_x(23,_ang);
        var _muzzle_y=py-40+lengthdir_y(23,_ang);
        g.ag_effect(_muzzle_x,_muzzle_y,g.col_gold,2);
        g.ag_sprite_effect(_muzzle_x,_muzzle_y,g.spr_fx_muzzle,0.32,_ang);
        var _web_bonus=(rope || web_launch>0)?1:0;
        g.ag_bullet(_muzzle_x,_muzzle_y,lengthdir_x(12,_ang),lengthdir_y(12,_ang),0,(mech?22:12)+(g.stage-1)*3+_web_bonus*4,4);
        training_shot=true;shoot_cd=(g.stage>=2)?10:14;energy-=5;g.ag_sfx(g.snd_shot,0.72,1);
    }
    if(keyboard_check_pressed(ord("E")) && melee_cd<=0) {
        melee_cd=23;melee_anim=11;g.ag_sfx(g.snd_melee_swing,0.78,1);
        var _damage=25+g.stage*6;
        for(var k=0;k<array_length(g.enemies);k++) {
            var e=g.enemies[k];
            if(abs(e.xx-(px+face*33))<70 && abs(e.yy-py)<85) {e.hp-=_damage;e.hit=8;e.xx+=face*15;g.ag_effect(e.xx,e.yy-25,g.col_gold,7);g.ag_sprite_effect(e.xx,e.yy-30,g.spr_fx_impact_cyan,0.46,0);g.ag_sfx_limited("melee_hit",g.snd_melee_hit,7,0.65,2);}
        }
        if(g.boss_active && abs(g.boss.xx-(px+face*38))<(g.boss.phase==2?95:145) && abs(g.boss.yy-py)<150) {g.ag_hitboss(_damage);g.ag_sfx_limited("melee_hit",g.snd_melee_hit,7,0.65,2);}
    }
    if(keyboard_check_pressed(ord("Q")) && g.stage>=2 && assist_cd<=0) {
        assist_cd=900;g.shake=12;
        for(var k=0;k<array_length(g.enemies);k++) if(abs(g.enemies[k].xx-px)<650) {g.enemies[k].hp-=60;g.enemies[k].hit=18;}
        if(g.boss_active && abs(g.boss.xx-px)<850) g.ag_hitboss(g.stage>=3?85:60);
        for(var k=0;k<array_length(g.bullets);k++) if(g.bullets[k].team==1) g.bullets[k].life=0;
        g.ag_effect(px,py-40,g.col_blue,40);g.ag_sfx(g.snd_assist,0.68,1);ifr=max(ifr,50);
        g.ag_notice(g.stage>=3?"BLUE / BLACK — 합동 엄호!":"BLUE — 전자기 펄스 지원!");
    }



