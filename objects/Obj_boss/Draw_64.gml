// Suppress native sprite drawing; Draw GUI renders at the shared virtual resolution.
if(g.mode!="play" && g.mode!="pause" && g.mode!="dead") exit;
if(!g.boss_active && !g.boss_done) exit;
var _camera=g.render_camera;
var _sx=xx-_camera;
g.ag_draw_boss(_sx,yy);
if(g.boss_active && tell>0) {
    var _red=g.col_red;var _cyan=g.col_blue;
    // Attack warnings must stay readable over both the parallax sky and dark ground.
    draw_set_alpha(0.26+0.20*(0.5+0.5*sin(g.tick*0.45)));
    if(g.stage==1) {
        if(attack==0) {draw_set_colour(_red);draw_line_width(0,yy-10,960,yy-10,7);}
        else if(attack==1) {draw_set_colour(_red);for(var j=-3;j<=3;j++) draw_circle((aimx+j*34)-_camera,480,18,true);}
        else {draw_set_colour(_red);draw_line_width(_sx,yy-50,clamp(_sx+sign(aimx-xx)*260,0,960),yy-50,5);}
    } else if(g.stage==2) {
        if(attack==0) {draw_set_colour(_cyan);for(var j=0;j<3;j++) draw_line_width(0,yy-42-j*23,960,yy-42-j*23,4);}
        else if(attack==1) {draw_set_colour(_red);for(var j=-1;j<=1;j++) draw_circle(aimx+j*110-_camera,466,24,true);}
        else {draw_set_colour(_red);draw_line_width(_sx,yy-55,clamp(_sx+sign(aimx-xx)*240,0,960),yy-55,6);}
    } else if(g.stage==3) {
        if(attack==0) {draw_set_colour(_red);draw_line_width(_sx-12,yy-87,aimx-_camera,aimy,4);draw_circle(aimx-_camera,aimy,28,true);}
        else if(attack==1) {draw_set_colour(_red);draw_line_width(0,yy-12,960,yy-12,8);}
        else {draw_set_colour(_red);for(var j=-2;j<=2;j++) draw_circle(aimx+j*74-_camera,466,22,true);}
    } else {
        draw_set_colour((phase==2)?_cyan:_red);
        if((phase==1 && attack==0) || (phase==2 && attack==2)) draw_circle(_sx,yy-72,74+sin(g.tick*0.4)*8,true);
        else if(attack==2 && phase==1) draw_line_width(_sx,yy-50,clamp(_sx+sign(aimx-xx)*280,0,960),yy-50,6);
        else {draw_line_width(_sx,yy-76,aimx-_camera,aimy,4);draw_circle(aimx-_camera,aimy,25,true);}
    }
    draw_set_alpha(1);
}
