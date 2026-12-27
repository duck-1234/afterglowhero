if(g.mode!="play" || !g.boss_active) exit;

age++;cd--;hit=max(0,hit-1);attack_anim=max(0,attack_anim-1);
var _human=(g.stage==2 || (g.stage==4 && phase==2));
if(_human && tell<=0 && dash<=0) xx+=sign(g.player.px-xx)*1.15;
if(dash>0) {
    xx+=dashdir*14;dash--;
    if(abs(g.player.px-xx)<62 && abs(g.player.py-yy)<88) g.ag_hurt(23,xx);
}
xx=clamp(xx,g.arena_left+100,g.arena_right-110);
if(abs(xx-g.player.px)<(_human?42:105) && abs(g.player.py-yy)<(_human?76:160)) g.ag_hurt(20,xx);
if(cd<=0 && tell<=0 && dash<=0) {
    tell=(g.stage==4 && phase==2)?30:48;
    g.ag_sfx_limited("boss_warn",g.snd_boss_warn,72,0.62,2);
    aimx=g.player.px;aimy=g.player.py-28;
    attack=irandom(2);
    cd=150-max(g.stage*9,9);
}
if(tell>0) {
    tell--;
    if(tell==0) {
        attack_anim=24;
        g.ag_sfx(g.snd_boss_attack,0.72,1);
        var _a=point_direction(xx,yy-70,aimx,aimy);
        var _dir=sign(aimx-xx);if(_dir==0)_dir=1;
        switch(g.stage) {
            case 1:
                if(attack==0) {
                    // Ash Titan: low shockwave that players must jump over.
                    for(var j=-2;j<=2;j++) g.ag_bullet(xx-24,yy-10+j*3,_dir*(5+abs(j)*0.4),0,1,20,8);
                } else if(attack==1) {
                    // Ember rain: a fan of heavy arcing-looking shots from above.
                    for(var j=-3;j<=3;j++) g.ag_bullet(xx-34,yy-126,lengthdir_x(5,_a+j*13),lengthdir_y(5,_a+j*13)+1.2,1,19,7);
                } else {dashdir=_dir;dash=29;}
                break;
            case 2:
                if(attack==0) {
                    // Warden: sweeping chain links across three vertical lanes.
                    for(var j=0;j<3;j++) for(var k=-1;k<=1;k++) g.ag_bullet(xx-28,yy-42-j*23,lengthdir_x(5.6,_a+k*11),lengthdir_y(5.6,_a+k*11),1,18,7);
                } else if(attack==1) {
                    // Mark three floor cells, then drop chain mines into them.
                    for(var j=-1;j<=1;j++) g.ag_bullet(aimx+j*110,yy-210,0,5.2,1,22,12);
                } else {dashdir=_dir;dash=25;}
                break;
            case 3:
                if(attack==0) {
                    // Null Hunter: deliberate cannon burst with a short pause between rounds.
                    for(var j=-1;j<=1;j++) g.ag_bullet(xx-68,yy-87,lengthdir_x(8,_a+j*4),lengthdir_y(8,_a+j*4),1,22,9);
                } else if(attack==1) {
                    // Low rail volley travels along the floor.
                    for(var j=0;j<5;j++) g.ag_bullet(xx-70,yy-12-j*2,_dir*(6.3+j*0.35),0,1,21,8);
                } else {
                    // Mortar fan lands around the locked position.
                    for(var j=-2;j<=2;j++) g.ag_bullet(aimx+j*74,yy-250,0,6.2,1,20,11);
                }
                break;
            case 4:
                if(phase==1) {
                    if(attack==0) {
                        // Mirror RED: expanding radial pulse before the armor awakens.
                        for(var j=0;j<12;j++) g.ag_bullet(xx-20,yy-108,lengthdir_x(5.2,j*30),lengthdir_y(5.2,j*30),1,20,7);
                    } else if(attack==1) {
                        for(var j=-3;j<=3;j++) g.ag_bullet(xx-36,yy-120,lengthdir_x(5.8,_a+j*12),lengthdir_y(5.8,_a+j*12),1,22,8);
                    } else {dashdir=_dir;dash=32;}
                } else {
                    if(attack==0) {
                        // Echo RED: fast three-beat aimed volley.
                        for(var j=-1;j<=1;j++) g.ag_bullet(xx,yy-56,lengthdir_x(7,_a+j*8),lengthdir_y(7,_a+j*8),1,19,6,g.spr_fx_boss_lance);
                    } else if(attack==1) {
                        dashdir=_dir;dash=23;
                        g.ag_sprite_effect(xx-_dir*48,yy-54,g.spr_fx_boss_slash,1.12,(_dir>0)?0:180);
                        for(var j=-1;j<=1;j++) g.ag_bullet(xx,yy-42,lengthdir_x(5.3,_a+j*18),lengthdir_y(5.3,_a+j*18),1,17,6,g.spr_fx_boss_lance);
                    } else {
                        for(var j=0;j<10;j++) g.ag_bullet(xx,yy-72,lengthdir_x(5.6,j*36),lengthdir_y(5.6,j*36),1,18,6,g.spr_fx_boss_lance);
                    }
                }
                break;
        }
        g.shake=max(g.shake,(g.stage==3 || (g.stage==4 && phase==1))?7:5);
    }
}
