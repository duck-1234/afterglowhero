if(g.mode!="play" && g.mode!="pause" && g.mode!="dead") exit;

    var _camera=g.render_camera;
    g.ag_background(g.stage,_camera);
    var _accents=[make_color_rgb(240,159,91),make_color_rgb(115,199,209),make_color_rgb(161,148,238),make_color_rgb(241,107,115)];
    var _accent=_accents[g.stage-1];
    // Subtle deterministic ambience. No calls to the gameplay RNG.
    for(var _i=0;_i<26;_i++) {
        var _px=((_i*179+1100-(floor(_camera*0.3) mod 960)+floor(g.tick*0.23)) mod 960);
        var _py=125+((_i*67+floor(g.tick*0.15)) mod 347);
        draw_set_alpha(0.16+(_i mod 3)*0.08);
        ag_box(_px,_py,(_i mod 4==0)?6:2,1,_accent);
    }
    draw_set_alpha(1);
    for(var k=0;k<array_length(g.platforms);k++) {
        var p=g.platforms[k];var _sx=p.xx-_camera;
        if(_sx+p.ww<0 || _sx>960) continue;
        ag_box(_sx,p.yy,p.ww,p.hh,make_color_rgb(25,33,46));
        ag_box(_sx,p.yy,p.ww,2,make_color_rgb(116,136,151));
        ag_box(_sx,p.yy+2,p.ww,2,make_color_rgb(57,75,93));
        var _first=max(0,floor(-_sx/48));
        for(var _n=_first;_n*48+8<p.ww && _sx+_n*48<960;_n++) {
            var _tx=_sx+_n*48;
            if(p.hh>=11) ag_box(_tx+5,p.yy+8,min(33,p.ww-_n*48-5),1,make_color_rgb(50,62,78));
            if(p.hh>=16 && _n mod 2==0) ag_box(_tx+5,p.yy+12,6,2,_accent);
        }
    }
    var _focus=-1;
    if(g.mode=="play" && !g.player.rope) _focus=g.player.web_target(device_mouse_x_to_gui(0)+_camera,device_mouse_y_to_gui(0));
    for(var k=0;k<array_length(g.anchors);k++) {
        var a=g.anchors[k];
        var _reach=point_distance(g.player.px,g.player.py-28,a.xx,a.yy)<680;
        draw_set_colour(k==_focus?g.col_gold:(_reach?g.col_blue:make_color_rgb(79,92,111)));
        if(k==_focus) {
            var _gx=a.xx-_camera;var _gy=a.yy;var _r=13+round(2*sin(g.tick*0.17));
            draw_line(_gx-_r,_gy-_r,_gx-_r+6,_gy-_r);draw_line(_gx-_r,_gy-_r,_gx-_r,_gy-_r+6);
            draw_line(_gx+_r,_gy-_r,_gx+_r-6,_gy-_r);draw_line(_gx+_r,_gy-_r,_gx+_r,_gy-_r+6);
            draw_line(_gx-_r,_gy+_r,_gx-_r+6,_gy+_r);draw_line(_gx-_r,_gy+_r,_gx-_r,_gy+_r-6);
            draw_line(_gx+_r,_gy+_r,_gx+_r-6,_gy+_r);draw_line(_gx+_r,_gy+_r,_gx+_r,_gy+_r-6);
        }draw_circle(a.xx-_camera,a.yy,9+sin(g.tick*0.08)*2,true);
        draw_line(a.xx-_camera-4,a.yy,a.xx-_camera+4,a.yy);draw_line(a.xx-_camera,a.yy-4,a.xx-_camera,a.yy+4);
    }
    if(g.stage<4) for(var k=1;k<=2;k++) {
        var _sx=k*1400+50-_camera;
        ag_box(_sx-3,410,6,56,(g.checkpoint_index>=k)?g.col_blue:g.col_gold);
        ag_box(_sx,410,25,16,(g.checkpoint_index>=k)?g.col_blue:g.col_gold);
    }
    if(g.player.rope) {draw_set_colour(abs(g.player.vx)>=8?g.col_gold:g.col_blue);draw_line_width(g.player.px-_camera,g.player.py-34,g.player.rope_x-_camera,g.player.rope_y,2);}

    draw_set_alpha(1);
