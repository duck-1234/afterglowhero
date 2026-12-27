if(!instance_exists(g) || g.mode!="play") exit;
hit=max(0,hit-1);age++;cd--;
if(hp<=0) {
    g.score+=100;g.kills++;g.ag_effect(xx,yy-25,g.col_gold,(kind==4)?24:14);
    g.ag_sprite_effect(xx,yy-28,(kind==4)?g.spr_fx_explosion:g.spr_fx_enemy_defeat,(kind==4)?0.78:0.56,0);
    if(kind==4) g.ag_sfx(g.snd_explosion,0.78,1); else g.ag_sfx_limited("enemy_down",g.snd_enemy_down,4,0.6,2);
    if(kind==4 && point_distance(xx,yy,g.player.px,g.player.py)<145) {g.ag_hurt(26,xx);g.shake=max(g.shake,9);}
    if(irandom(3)==0) g.ag_pickup(xx,436,0);
    instance_destroy();exit;
}
if(abs(xx-g.player.px)>850) exit;
var _dir=sign(g.player.px-xx);if(_dir==0)_dir=1;
var _dist=abs(g.player.px-xx);
switch(kind) {
    case 0: xx+=_dir*move_speed;yy=466;break;
    case 1: if(_dist>300)xx+=_dir*0.7;yy=466;break;
    case 2: xx+=_dir*0.9;yy=310+sin(age*0.045)*30;break;
    case 3: // Rustguard: armored front line.
        xx+=_dir*move_speed*0.72;yy=466;break;
    case 4: // Chain bomber: tries to close, then detonates on defeat.
        if(_dist>75)xx+=_dir*move_speed*1.1;yy=466;break;
    case 5: // Rift artillery: holds the air and launches a three-shot fan.
        if(_dist>460)xx+=_dir*0.55;yy=260+sin(age*0.055)*24;break;
    case 6: // Echo hunter: warning pause, then a fast ground rush.
        if(dash>0){xx+=dashdir*6.2;dash--;if(abs(xx-g.player.px)<48)g.ag_hurt(contact_damage,xx);}
        else {xx+=_dir*0.85;yy=466;if(cd<=0 && _dist<620){dashdir=_dir;dash=16;cd=175;g.ag_effect(xx,yy-28,g.col_blue,5);}}
        break;
}
if(abs(xx-g.player.px)<29 && abs(yy-g.player.py)<55) g.ag_hurt(contact_damage,xx);
if(kind==4 && cd<=0 && _dist<520) {
    g.ag_sfx_limited("enemy_fire",g.snd_enemy_fire,8,0.42,3);
    var _a=point_direction(xx,yy-28,g.player.px,g.player.py-30);
    for(var j=-1;j<=1;j++)g.ag_bullet(xx,yy-28,lengthdir_x(5.8,_a+j*13),lengthdir_y(5.8,_a+j*13),1,16+g.stage,6);
    cd=160-g.stage*8;
} else if(kind==5 && cd<=0 && _dist<780) {
    g.ag_sfx_limited("enemy_fire",g.snd_enemy_fire,8,0.42,3);
    var _a=point_direction(xx,yy,g.player.px,g.player.py-30);
    for(var j=-1;j<=1;j++)g.ag_bullet(xx,yy-10,lengthdir_x(projectile_speed,_a+j*8),lengthdir_y(projectile_speed,_a+j*8),1,15+g.stage*2,7);
    cd=120-g.stage*5;
} else if((kind==1 || kind==2) && cd<=0 && _dist<650) {
    g.ag_sfx_limited("enemy_fire",g.snd_enemy_fire,8,0.42,3);
    var _a=point_direction(xx,yy-28,g.player.px,g.player.py-30);
    g.ag_bullet(xx,yy-28,lengthdir_x(projectile_speed,_a),lengthdir_y(projectile_speed,_a),1,12+g.stage*2,5);cd=100-g.stage*10;
}
x=xx;y=yy;
