if(g.mode!="play" && g.mode!="pause" && g.mode!="dead") exit;
    var _camera=g.render_camera;
    if(ifr<=0 || (g.tick div 4) mod 2==0) {
        if(mech && sprite_exists(g.spr_mecha)) {
            var _mf=0;
            if(hurt_flash>0) _mf=6;
            else if(melee_anim>0) _mf=5;
            else if(mouse_check_button(mb_left)) _mf=(shoot_cd>7)?4:3;
            else if(abs(vx)>0.8 && grounded) _mf=1+(g.tick div 9 mod 2);
            else _mf=(g.tick div 24 mod 2==0)?0:7;
            var _mxscale=(face<0)?0.56:-0.56;
            draw_sprite_ext(g.spr_mecha,_mf,px-_camera,py,_mxscale,0.56,0,c_white,1);
        } else g.ag_actor(px-_camera,py,c_white,1,face);
    }
    if(melee_anim>0) {
        draw_set_colour(g.col_gold);draw_line_width(px-_camera+face*18,py-50,px-_camera+face*80,py-12,5);
        draw_set_colour(c_white);draw_line_width(px-_camera+face*22,py-50,px-_camera+face*85,py-15,2);
    }
