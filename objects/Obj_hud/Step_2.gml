if(!instance_exists(g) || !instance_exists(g.player)) exit;
if(g.mode=="title" || g.mode=="story" || g.mode=="ending") {
 if(g.mode=="title" || g.mode=="story") {intro_stage=0;training_started=false;training_step=-1;}
 hp_display=g.player.hp;energy_display=g.player.energy;exit;
}
if(g.mode=="play") {
 var _p=g.player;
 if(g.stage==1 && !training_started) {
  training_started=true;
  training_step=(g.checkpoint==110 && _p.px<200)?0:-1;
 }
 if(training_step>=0) {
  if(g.stage!=1 || _p.px>950 || g.boss_active || keyboard_check_pressed(vk_f1)) training_step=-1;
  else {
   switch(training_step) {
    case 0: if(abs(_p.px-110)>=36) training_step=1; break;
    case 1: if(_p.training_jump) training_step=2; break;
    case 2: if(_p.web_used) training_step=3; break;
    case 3: if(_p.training_release) training_step=4; break;
    case 4: if(_p.training_shot) {training_step=5;training_ticks=150;} break;
    case 5: training_ticks--; if(training_ticks<=0) training_step=-1; break;
   }
  }
 }
 if(intro_stage!=g.stage) {intro_stage=g.stage;intro_ticks=132;}
 else intro_ticks=max(0,intro_ticks-1);
}
hp_display=lerp(hp_display,g.player.hp,smoothing);
energy_display=lerp(energy_display,g.player.energy,smoothing);
if(g.boss_active && instance_exists(g.boss)) {
 if(last_boss!=g.boss || last_phase!=g.boss.phase) {last_boss=g.boss;last_phase=g.boss.phase;boss_display=g.boss.hp/g.boss.maxhp;}
 boss_display=lerp(boss_display,g.boss.hp/max(1,g.boss.maxhp),smoothing);
}
