if(g.mode!="play") exit;
        var b=id;b.prev_x=b.xx;b.prev_y=b.yy;b.xx+=b.dx;b.yy+=b.dy;b.life--;
        if(b.team==0 && b.life>0) {
            for(var j=0;j<array_length(g.enemies);j++) {
                var e=g.enemies[j];
                if(e.hp>0 && abs(b.xx-e.xx)<24+b.rr && b.yy>e.yy-58 && b.yy<e.yy+4) {var _damage=b.damage;if(e.kind==3 && sign(b.dx)==sign(e.xx-g.player.px)) _damage=max(5,b.damage*0.45);e.hp-=_damage;e.hit=7;b.life=0;g.ag_effect(b.xx,b.yy,g.col_gold,3);g.ag_sprite_effect(b.xx,b.yy,g.spr_fx_enemy_hit,0.42,0);break;}
            }
            if(b.life>0 && g.boss_active && abs(b.xx-g.boss.xx)<(g.boss.phase==2?29:86) && b.yy>g.boss.yy-(g.boss.phase==2?72:190) && b.yy<g.boss.yy) {g.ag_hitboss(b.damage);b.life=0;}
        } else if(b.team==1 && b.life>0 && abs(b.xx-g.player.px)<16+b.rr && b.yy>g.player.py-55-b.rr && b.yy<g.player.py+b.rr) {g.ag_hurt(b.damage,b.xx);b.life=0;}
        if(b.life<=0 || b.xx<g.camx-500 || b.xx>g.camx+1500 || b.yy>570 || b.yy< -80) instance_destroy();
