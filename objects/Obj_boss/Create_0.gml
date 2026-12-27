g=instance_find(Obj_game,0);
xx=x;yy=466;var _max=[0,460,440,560,700];hp=_max[g.stage];maxhp=hp;
phase=1;cd=100;age=0;tell=0;attack=0;attack_anim=0;aimx=0;aimy=0;hit=0;dash=0;dashdir=1;
ag_hitboss = function(_damage) {

    if(!g.boss_active || g.boss_done) return;
    hp=max(0,hp-_damage); hit=7;
    g.ag_effect(xx,yy-55,g.col_gold,4);
    g.ag_sprite_effect(xx,yy-76,g.spr_fx_enemy_hit,0.6,0);
    if(hp<=0) {
        if(g.stage==4 && phase==1) {
            phase=2; maxhp=520;hp=520;cd=130;tell=0;dash=0;
            xx=g.world_w-460;for(var bi=0;bi<array_length(g.bullets);bi++) g.bullets[bi].life=0;g.player.hp=min(g.player.hpmax,g.player.hp+60);g.player.ifr=120;g.shake=20;
            g.ag_sfx(g.snd_boss_phase,0.88,1);
            g.ag_effect(xx,yy-80,g.col_blue,45);
            g.ag_notice("최종 2페이즈 — 갑주 재점화 / 체력 60 회복");
        } else {
            g.boss_done=true;g.boss_active=false;g.victory_timer=150;for(var bi=0;bi<array_length(g.bullets);bi++) g.bullets[bi].life=0;g.score+=1500*g.stage;
            g.ag_sfx(g.snd_boss_down,0.82,1);
            g.ag_effect(xx,yy-70,g.col_gold,60);g.shake=18;
            g.ag_notice((g.stage==2)?"비오 구출 성공 — 연구소로 귀환합니다":"위협 제거 — 다음 신호를 수신합니다");
        }
    }

};
ag_draw_boss = function(_bx,_by) {
    var _idx=(g.stage==1)?0:((g.stage==2)?1:((g.stage==3)?2:((phase==1)?3:4)));
    var _spr=g.spr_boss[_idx];
    if(sprite_exists(_spr)) {
        // Boss artwork faces left by default; mirror it when the player is right.
        var _toward=sign(g.player.px-xx);
        if(_toward==0) _toward=-1;
        var _xdir=(_toward<0)?1:-1;
        var _frames=max(1,sprite_get_number(_spr));
        var _frame=0;
        if(hit>0) _frame=min(6,_frames-1);
        else if(tell>0) _frame=clamp(2+floor((48-tell)/((_idx==2)?18:12)),2,min(5,_frames-1));
        else if(dash>0) _frame=min(4,_frames-1);
        else if(attack_anim>0) _frame=min(4+floor((24-attack_anim)/((_idx==2)?18:12)),min(5,_frames-1));
        else _frame=(age div ((_idx==2)?36:18) mod 2==0)?0:min(7,_frames-1);
        var _scale=(_idx==4)?0.68:((_idx==3)?0.40:0.88);
        // The supplied final-boss art is a single pose. Layer subtle breathing,
        // hover, and ignition effects over it so the phase change feels alive.
        var _hover=0;
        if(_idx==4) {
            _hover=sin(g.tick*0.075)*3;
            _scale*=1+0.012*sin(g.tick*0.11);
            draw_set_alpha(0.20+0.10*sin(g.tick*0.09));
            draw_set_colour(make_color_rgb(255,44,67));
            draw_ellipse(_bx-58,_by-8,_bx+58,_by+5,false);
            draw_set_alpha(0.36+0.18*sin(g.tick*0.14));
            draw_set_colour(make_color_rgb(255,73,82));
            draw_circle(_bx,_by-110-_hover,34+sin(g.tick*0.1)*5,false);
            draw_set_alpha(1);
            // Red embers rise from the awakened armor.
            for(var _i=0;_i<5;_i++) {
                var _t=(g.tick*0.65+_i*29) mod 96;
                var _ex=_bx+sin(g.tick*0.035+_i*2.1)*(24+_t*0.32);
                var _ey=_by-28-_t;
                draw_set_colour(make_color_rgb(255,(( _i mod 2)==0)?92:154,70));
                draw_circle(_ex,_ey,1+(_i mod 2),true);
            }
        }
        var _tint=(hit>0)?make_color_rgb(255,205,205):c_white;
        draw_sprite_ext(_spr,_frame,_bx,_by+_hover,_scale*_xdir,_scale,0,_tint,1);
        if(_idx==4 && tell>0) {
            // Energy traces trail the armor during each attack wind-up.
            draw_set_alpha(0.65);
            draw_set_colour((attack==2)?make_color_rgb(255,226,146):make_color_rgb(255,73,82));
            var _sweep=sin(g.tick*0.2)*18;
            draw_line_width(_bx-34,_by-168+_sweep,_bx-66,_by-117+_sweep,3);
            draw_line_width(_bx+36,_by-162-_sweep,_bx+66,_by-112-_sweep,3);
            draw_set_alpha(1);
        }
    }
};
