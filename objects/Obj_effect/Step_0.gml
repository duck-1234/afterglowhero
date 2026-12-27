if(g.mode!="play") exit;
if(fx_spr>=0) {
    if(!sprite_exists(fx_spr)) { instance_destroy(); exit; }
    fx_frame+=0.34;
    if(fx_frame>=sprite_get_number(fx_spr)) instance_destroy();
    exit;
}
x+=dx;y+=dy;dy+=0.12;life--;if(life<=0) instance_destroy();
