if(g.mode!="play") exit;

if(point_distance(g.player.px,g.player.py-28,xx,yy)<42) {
    if(kind==1) {
        g.rescues++;
        g.score+=300;
        g.player.hp=min(g.player.hpmax,g.player.hp+15);
        g.ag_notice("민간인 대피 완료 +300");
        g.ag_sfx(g.snd_rescue,0.82,2);
    } else {
        g.player.hp=min(g.player.hpmax,g.player.hp+22);
        g.player.energy=min(100,g.player.energy+20);
        g.score+=25;
        g.ag_sfx(g.snd_pickup,0.7,2);
    }
    g.ag_effect(xx,yy,g.col_blue,10);
    instance_destroy();
}
