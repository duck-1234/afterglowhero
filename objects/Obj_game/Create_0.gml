/// AFTERGLOW HERO — complete campaign controller
randomize();
game_set_speed(60, gamespeed_fps);
display_set_gui_size(960, 540);
window_set_size(1280, 720);
window_set_caption("AFTERGLOW HERO | Object Edition");
gpu_set_texfilter(false);
window_set_cursor(cr_none);
font_main = font_add(working_directory+"Pretendard-Regular.ttf",18,false,false,32,55203);
font_heading = font_add(working_directory+"Pretendard-Medium.ttf",27,false,false,32,55203);
font_title = font_add(working_directory+"Pretendard-Medium.ttf",38,false,false,32,55203);
font_small = font_add(working_directory+"Pretendard-Medium.ttf",15,false,false,32,55203);
mode = "title";
stage = 1; tick = 0; camx = 0; shake = 0; render_camera = 0;
    
   score = 0; rescues = 0;
    
   
   
world_w = 5400; arena_left=world_w-1100; arena_right=arena_left+960; arena_pan=false; checkpoint = 110; checkpoint_index = 0;
checkpoint_score=0;checkpoint_rescues=0;checkpoint_kills=0;
enemies = []; bullets = []; platforms = []; anchors = []; pickups = [];
boss = undefined; boss_active = false; boss_done = false; victory_timer = 0;
scene_lines = []; scene_images = []; scene_index = 0; scene_next = 1; scene_age = 0;
msg = ""; msg_timer = 0; paused_from = "play";
 boss_intro = false; 
play_frames = 0; kills = 0; deaths = 0;
save_exists = file_exists("afterglow_save.ini");
col_red = make_color_rgb(232,73,82);
col_blue = make_color_rgb(75,205,241);
col_gold = make_color_rgb(245,188,104);
col_dark = make_color_rgb(12,16,28);
spr_pickup_health=sprite_add(working_directory+"assetpack/04_pickups/pickup_health_strip6.png",6,false,false,24,24);
spr_pickup_rescue=sprite_add(working_directory+"assetpack/04_pickups/pickup_rescue_strip6.png",6,false,false,24,24);
// Projectile origins sit at the center of a 32×16 frame so visuals, aim, and hits align.
spr_projectile_hero=sprite_add(working_directory+"assetpack/02_projectiles/projectile_bolt_amber_strip6.png",6,false,false,16,8);
spr_projectile_enemy=sprite_add(working_directory+"assetpack/02_projectiles/projectile_orb_red_strip6.png",6,false,false,16,8);
// Additional authored enemy animation strips (ground units: bottom-center origin;
// hover units: center origin) copied from the expansion asset pack.
spr_enemy_custom=[
 sprite_add(working_directory+"assetpack/09_combat/rustguard_strip6.png",6,false,false,48,96),
 sprite_add(working_directory+"assetpack/09_combat/chain_bomber_strip8.png",8,false,false,48,96),
 sprite_add(working_directory+"assetpack/09_combat/rift_artillery_strip8.png",8,false,false,48,48),
 sprite_add(working_directory+"assetpack/09_combat/echo_hunter_strip8.png",8,false,false,48,96)
];
spr_mecha=sprite_add(working_directory+"assetpack/09_combat/red_mecha_strip8.png",8,false,false,64,128);
spr_fx_impact_red=sprite_add(working_directory+"assetpack/09_combat/red_impact_strip4.png",4,false,false,32,32);
spr_fx_impact_cyan=sprite_add(working_directory+"assetpack/09_combat/cyan_impact_strip4.png",4,false,false,32,32);
spr_fx_muzzle=sprite_add(working_directory+"assetpack/09_combat/fx_muzzle_amber_strip6.png",6,false,false,48,48);
spr_fx_enemy_hit=sprite_add(working_directory+"assetpack/09_combat/enemy_hit_strip4.png",4,false,false,32,32);
spr_fx_enemy_defeat=sprite_add(working_directory+"assetpack/09_combat/enemy_defeat_strip4.png",4,false,false,32,32);
spr_fx_explosion=sprite_add(working_directory+"assetpack/09_combat/medium_explosion_strip4.png",4,false,false,32,32);
spr_fx_boss_slash=sprite_add(working_directory+"assetpack/09_combat/boss_energy_slash_strip6.png",6,false,false,64,64);
spr_fx_boss_lance=sprite_add(working_directory+"assetpack/09_combat/boss_energy_lance_strip6.png",6,false,false,32,16);
spr_boss=[
 sprite_add(working_directory+"assetpack/09_combat/iron_maw_strip8.png",8,false,false,96,224),
 sprite_add(working_directory+"assetpack/09_combat/binder_strip8.png",8,false,false,96,224),
 sprite_add(working_directory+"assetpack/09_combat/null_track_strip8.png",8,false,false,96,224),
 sprite_add(working_directory+"assetpack/09_combat/final_boss_phase1_strip8.png",8,false,false,256,820),
 sprite_add(working_directory+"assetpack/09_combat/final_boss_phase2_refined_strip8.png",8,false,false,128,352)
];

muted=false;
snd_music=audio_create_stream(working_directory+"afterglow_theme.ogg");
snd_shot=audio_create_stream(working_directory+"shot.ogg");
snd_hit=audio_create_stream(working_directory+"hit.ogg");
snd_jump=audio_create_stream(working_directory+"jump.ogg");
snd_win=audio_create_stream(working_directory+"win.ogg");
sfx_buffers=[];sfx_sounds=[];
load_sfx = function(_name) {
    var _wav=buffer_load(working_directory+_name);
    if(_wav<0) return -1;
    var _file_size=buffer_get_size(_wav);
    if(_file_size<=44) {buffer_delete(_wav);return -1;}
    var _pcm_size=_file_size-44;
    var _pcm=buffer_create(_pcm_size,buffer_fixed,1);
    buffer_copy(_wav,44,_pcm_size,_pcm,0);
    buffer_delete(_wav);
    var _sound=audio_create_buffer_sound(_pcm,buffer_s16,22050,0,_pcm_size,audio_mono);
    array_push(sfx_buffers,_pcm);array_push(sfx_sounds,_sound);
    return _sound;
};
snd_ui_move=load_sfx("sfx_ui_move.wav");
snd_ui_confirm=load_sfx("sfx_ui_confirm.wav");
snd_melee_swing=load_sfx("sfx_melee_swing.wav");
snd_melee_hit=load_sfx("sfx_melee_hit.wav");
snd_web=load_sfx("sfx_web.wav");
snd_enemy_fire=load_sfx("sfx_enemy_fire.wav");
snd_enemy_down=load_sfx("sfx_enemy_down.wav");
snd_explosion=load_sfx("sfx_explosion.wav");
snd_pickup=load_sfx("sfx_pickup.wav");
snd_rescue=load_sfx("sfx_rescue.wav");
snd_checkpoint=load_sfx("sfx_checkpoint.wav");
snd_boss_warn=load_sfx("sfx_boss_warn.wav");
snd_boss_attack=load_sfx("sfx_boss_attack.wav");
snd_boss_phase=load_sfx("sfx_boss_phase.wav");
snd_boss_down=load_sfx("sfx_boss_down.wav");
snd_assist=load_sfx("sfx_assist.wav");
audio_master_gain(0.55);
music_voice=audio_play_sound(snd_music,0,true);
ini_open("afterglow_options.ini");
music_level=clamp(ini_read_real("presentation","music",3),0,4);
shake_enabled=ini_read_real("presentation","shake",1)!=0;
ini_close();
if(music_voice>=0) audio_sound_gain(music_voice,music_level/4,0);
skip_hold=0;
save_presentation=function() {
 ini_open("afterglow_options.ini");
 ini_write_real("presentation","music",music_level);
 ini_write_real("presentation","shake",shake_enabled?1:0);
 ini_close();
};

sfx_gate=ds_map_create();
ag_sfx = function(_sound,_gain=1,_priority=1) {
    if(muted || _sound<0) return;
    var _instance=audio_play_sound(_sound,_priority,false);
    if(_instance>=0) audio_sound_gain(_instance,_gain,0);
};
ag_sfx_limited = function(_key,_sound,_cooldown,_gain=1,_priority=1) {
    if(muted || _sound<0) return;
    var _last=ds_map_exists(sfx_gate,_key)?ds_map_find_value(sfx_gate,_key):-100000;
    if(tick-_last<_cooldown) return;
    ds_map_set(sfx_gate,_key,tick);
    ag_sfx(_sound,_gain,_priority);
};



ag_notice = function(_s) {
 msg = _s; msg_timer = 210; 
};
ag_effect = function(_x,_y,_colour,_n) {
 for(var _i=0;_i<_n;_i++) instance_create_depth(_x,_y,-60,Obj_effect,{colour:_colour});
};
ag_sprite_effect = function(_x,_y,_spr,_scale,_angle) {
 if(!sprite_exists(_spr)) return;
 instance_create_depth(_x,_y,-61,Obj_effect,{fx_spr:_spr,fx_scale:_scale,fx_angle:_angle,fx_frame:0});
};
ag_save = function() {

    ini_open("afterglow_save.ini");
    ini_write_real("campaign","stage",stage);
    ini_write_real("campaign","score",checkpoint_score);
    ini_write_real("campaign","checkpoint",checkpoint);
    ini_write_real("campaign","rescues",checkpoint_rescues);
    ini_write_real("campaign","kills",checkpoint_kills);
    ini_write_real("campaign","frames",play_frames);
    ini_write_real("campaign","deaths",deaths);
    ini_close(); save_exists=true;

};
ag_load = function() {

    ini_open("afterglow_save.ini");
    var _st=clamp(ini_read_real("campaign","stage",1),1,4);
    var _before_boss=(_st==4)?1100:4300;
    var _cp=clamp(ini_read_real("campaign","checkpoint",110),110,_before_boss);
    score=ini_read_real("campaign","score",0);
    rescues=ini_read_real("campaign","rescues",0);
    kills=ini_read_real("campaign","kills",0);
    play_frames=ini_read_real("campaign","frames",0);
    deaths=ini_read_real("campaign","deaths",0);
    ini_close(); ag_stage(_st);
    if (_st<4 || _cp==_before_boss) {
        checkpoint=_cp; checkpoint_index=min(2,floor(_cp/1400));
        player.px=_cp;
        for(var j=array_length(enemies)-1;j>=0;j--) if(_cp==_before_boss || enemies[j].xx<player.px-200) instance_destroy(enemies[j]);
        for(var j=array_length(pickups)-1;j>=0;j--) if(_cp==_before_boss || pickups[j].xx<player.px-200) instance_destroy(pickups[j]);
    }
    camx=clamp(player.px-300,0,world_w-960);
    render_camera=floor(camx);

};
ag_story = function(_which) {

    mode="story"; scene_index=0; scene_age=0; skip_hold=0; scene_images=[];
    switch(_which) {
        case 0:
            scene_next=1;
            scene_images=[Spr_opening_1,Spr_opening_2,Spr_opening_3,Spr_opening_4,Spr_opening_5,Spr_opening_6,Spr_opening_7];
            scene_lines=[
              ["A씨", "오늘도 허름한 장난감 수리점에 출근해 고장 난 장난감을 고친다.\n한때 지구를 지키던 히어로 팀의 리더였지만, 지금은 조용한 일상을 살고 있다."],
              ["긴급 뉴스", "정체불명의 괴수가 도심에 나타났습니다! 시민들은 안전한 곳으로 대피하십시오!\n창밖의 괴수는 과거 A씨가 맞서 싸웠던 적이었다."],
              ["붉은 신호", "책상 위에 놓인 변신 장치가 붉게 점멸했다.\n잊힌 줄 알았던 출동 신호가 다시 켜진 것이다."],
              ["A씨", "장치에 손을 뻗자, 오래전 동료들과 지켜낸 약속이 떠올랐다.\n그는 더는 모른 척할 수 없었다."],
              ["RED", "변신—! 낡은 영웅의 이름은 잊혔어도, 지키려던 사람들은 아직 그곳에 있었다.\nA씨는 다시 현장으로 향한다."],
              ["한때의 동료들", "그는 수많은 아이와 시민의 동경을 받던 팀의 리더였다.\n이제 동료들의 얼굴은 오래된 사진 속에 남아 있다."],
              ["A씨 / RED", "그 시절이 끝났어도, 지켜야 할 세상까지 사라진 건 아니다.\n잊혀진 리더의 자신과 동료와 세계를 위한 싸움이 다시 시작된다!"]]; break;
        case 1:
            scene_next=2;
            scene_lines=[
              ["크로마", "돌아왔구나, 레드. 메카 긴급 기동도 성공했어.\n하지만 비오, 블랙이 폐허 구역에서 붙잡혔다."],
              ["시게루 / BLUE", "난 이토루와 메이를 만나러 갈게.\n레드, 비오를 부탁해. 네 발사 장치도 손봐 뒀어."],
              ["A씨 / RED", "좋아. 누구도 두고 가지 않아.\n블루, 통신 지원을 부탁한다."],
              ["장비 업그레이드", "강화 탄환 · 최대 체력 증가 · Q 블루 지원 해금\n폐허 구역으로 이동합니다."]]; break;
        case 2:
            scene_next=3;
            scene_lines=[
              ["비오 / BLACK", "늦었잖아, 대장. 그래도… 올 줄 알았어.\n아직 구조를 기다리는 사람들이 있어."],
              ["시게루 / BLUE", "그린과 옐로는 돌아오지 않겠대.\n지금의 가족과 일상을 지키고 싶어 했어."],
              ["메이 / YELLOW · 원격 통신", "함께 출동할 수는 없지만, 메카 접속 키를 보낼게요.\n이토루와 저는 여기서 대피로와 원격 시스템을 맡겠어요."],
              ["크로마", "A-34, A-49 구역에 추가 침공!\n레드와 블루는 게이트로, 블랙은 민간인 구조를 맡아 줘."],
              ["이토루 / GREEN · 원격 통신", "방식이 달라도 같은 팀이야.\n게이트 앞에서 우리 신호를 기다려."],
              ["장비 업그레이드", "고속 웹 릴 · 강화 근접 공격 · Q 블랙/블루 합동 지원\n게이트 외곽으로 이동합니다."]]; break;
        case 3:
            scene_next=4;
            scene_lines=[
              ["크로마", "이계 전차가 멈췄어. 게이트의 중심이 열린다!\n전원, 레드에게 출력을 연결해!"],
              ["A씨 / RED", "검은 메카… 저 안의 신호는… 내 것과 같아?"],
              ["또 다른 RED", "나는 너다. 아무도 영웅을 기억하지 않던 세계의,\n마지막 생존자."],
              ["또 다른 RED", "너희 세계도 잊고 있었지. 그래서 내가 적이 되었다.\n너희가 무너지기 전에, 영웅의 필요를 각인시키기 위해."],
              ["A씨 / RED", "공포로 기억하게 만드는 건 수호가 아니야.\n네가 잃은 세계의 몫까지, 우리가 지켜 보이겠어."]]; break;
        case 4:
            scene_next=5;
            scene_lines=[
              ["또 다른 RED", "그날… 나에게도 이렇게 응답해 줄 누군가가 있었다면.\n너희는 끝내 서로를 잊지 않았구나."],
              ["A씨 / RED", "네 상실이 이 사람들을 다치게 할 이유는 되지 않아.\n이제 침공은 끝이야. 남은 일은 우리가 책임질게."],
              ["또 다른 RED", "그래… 더는 나 같은 영웅이 필요 없는 세계로.\n부탁한다, 또 다른 나."],
              ["크로마", "게이트 소멸. 전 구역 침공 반응 정지.\n수고했다. 모두 돌아오자."],
              ["며칠 뒤 / 장난감 수리점", "아저씨, 이 레드도 고칠 수 있어요?\n물론이지. 영웅은 몇 번이고 다시 일어나니까."],
              ["AFTERGLOW HERO", "변신 장치가 다시 빛난다.\n이번에는, 응답하는 다섯 개의 신호와 함께."]]; break;
    }

};
ag_stage = function(_st) {

    with(Obj_enemy) instance_destroy(); with(Obj_projectile) instance_destroy();
    with(Obj_pickup) instance_destroy(); with(Obj_boss) instance_destroy(); with(Obj_effect) instance_destroy();

    stage=_st; mode="play"; player.hpmax=120+(stage-1)*20; player.hp=player.hpmax; player.energy=100;
    player.px=110; player.py=466; player.vx=0; player.vy=0; player.face=1; camx=0; render_camera=0; player.ifr=90;
    checkpoint=110; checkpoint_index=0; checkpoint_score=score; checkpoint_rescues=rescues; checkpoint_kills=kills; player.rope=false; player.coyote=0; player.jump_buffer=0;
    player.training_jump=false; player.training_release=false; player.training_shot=false;
    player.web_launch=0; player.web_used=false; player.shoot_cd=0; player.melee_cd=0; player.assist_cd=0; player.melee_anim=0; player.drop_timer=0;
    boss_active=false; boss_done=false; boss_intro=false; victory_timer=0; player.mech=false;
    enemies=[]; bullets=[];  platforms=[]; anchors=[]; pickups=[];
    world_w=(stage==4)?2200:5400;
    // Use the existing entrance wall as the left edge of the fixed 960px view.
    arena_left=world_w-1100; arena_right=arena_left+960; arena_pan=false;
    // Static geometry is placed in Room1. Each stage has its own editor layers.
    var _stage_layer="Stage"+string(stage)+"_";
    with(Obj_platform) {
        var _placed_layer=layer_get_name(layer);
        if(string_pos("Stage"+string(other.stage)+"_",_placed_layer)==1 || string_pos("Stage "+string(other.stage)+" ·",_placed_layer)==1) { g=other; array_push(other.platforms,id); }
    }
    with(Obj_anchor) {
        var _placed_layer=layer_get_name(layer);
        if(string_pos("Stage"+string(other.stage)+"_",_placed_layer)==1 || string_pos("Stage "+string(other.stage)+" ·",_placed_layer)==1) { g=other; array_push(other.anchors,id); }
    }
    if(stage<4) {
        // Curated encounter rosters keep each district's threat rhythm distinct.
        var _primary=[];
        var _wing=[];
        switch(stage) {
            case 1:
                _primary=[0,1,0,3,0,1,2,3,0];
                _wing=[2,0,1,0,2,0,1,0,2];
                break;
            case 2:
                _primary=[1,4,1,2,4,1,2,4,1];
                _wing=[2,0,3,0,2,0,3,0,2];
                break;
            default:
                _primary=[2,5,2,1,5,0,2,5,1];
                _wing=[0,1,2,0,3,0,1,0,2];
                break;
        }
        for(var k=0;k<9;k++) {
            // Hand-paced encounter groups: quiet gaps and paired waves vary per chapter.
            var _routes=[[630,1010,1510,1960,2160,2760,3220,3550,3860],
                         [420,720,1240,1690,2200,2410,2840,3430,3850],
                         [480,900,1110,1610,1920,2470,2700,3200,3810]];
            var _x=_routes[stage-1][k];
            var _y=330-((k+stage) mod 3)*42;
            ag_enemy(_x+260,_primary[k]);
            if(stage!=1 || k>1) {
            if(k mod 2==0) ag_enemy(_x+360,_wing[k]);
            else ag_enemy(_x+385,(stage==1)?3:((stage==2)?4:5));
            }
            if(stage==1 && k==0) ag_pickup(670,322,1);
            else ag_pickup(_x+95,_y-24,(k mod 3==0)?1:0);
        }
        var _sky_route=[[[865,303],[2113,315],[3451,264]],[[859,325],[2165,290],[3450,248]],[[865,278],[2133,236],[3415,217]]];
        var _stops=_sky_route[stage-1];
        for(var _stop=0;_stop<array_length(_stops);_stop++) {
            var _deck=_stops[_stop];
            ag_pickup(_deck[0],_deck[1]-25,0);
        }
        if(stage>1) ag_notice("고리 조준 → 우클릭 유지 → 놓아서 도약 · Q 지원");
    } else {
        ag_enemy(390,4);ag_enemy(690,5);ag_enemy(940,6);ag_enemy(1280,4);ag_enemy(1530,6);
        ag_notice("최종 결전 — 잔광 추적자들을 돌파하고 검은 메카를 저지하라");
    }
    var _max=[0,460,440,560,700];
    boss=instance_create_depth(world_w-390,466,-30,Obj_boss);ag_hitboss=boss.ag_hitboss;ag_draw_boss=boss.ag_draw_boss;

};
ag_step_finish = function() {

    if(victory_timer>0 && mode=="play") {victory_timer--;if(victory_timer==0) ag_story(stage);}
    if(boss_active || victory_timer>0) camx=arena_left;
    else if(!boss_done) {
        // One-way approach pan, eased at both ends. Never forcibly push the player.
        if(player.px>=arena_left+20) arena_pan=true;
        if(arena_pan) {
            var _progress=clamp((player.px-arena_left-20)/330,0,1);
            var _ease=_progress*_progress*(3-2*_progress);
            var _goal=lerp(arena_left-340,arena_left,_ease);
            var _gap=max(0,_goal-camx);
            camx=min(arena_left,camx+min(_gap,clamp(_gap*0.24,1,18)));
            // Resume normal follow if the player backs out of the entrance.
            if(player.px<arena_left-120) arena_pan=false;
        } else camx=lerp(camx,clamp(player.px-340,0,arena_left),0.09);
    }


};

ag_enemy = function(_x,_kind) {
 var _e=instance_create_depth(_x,466,-20,Obj_enemy);
 _e.kind=_kind;
 _e.maxhp=36+stage*9+((_kind==1 || _kind==3)?16:0)+((_kind==6)?8:0);
 _e.hp=_e.maxhp;
 _e.move_speed=(_kind==3)?0.82:((_kind==4)?1.65:((_kind==6)?1.45:(1.2+stage*0.12)));
 _e.contact_damage=(_kind==4 || _kind==6)?21:13+stage*2;
 _e.projectile_speed=(_kind==5)?6.8:((_kind==6)?5.5:4);
 _e.dash=0;_e.dashdir=1;
 return _e;
};
ag_bullet = function(_x,_y,_dx,_dy,_team,_damage,_radius,_shot_spr=-1) {
 return instance_create_depth(_x,_y,-40,Obj_projectile,{dx:_dx,dy:_dy,team:_team,damage:_damage,rr:_radius,shot_spr:_shot_spr});
};
ag_pickup = function(_x,_y,_kind) {
 return instance_create_depth(_x,_y,-10,Obj_pickup,{kind:_kind});
};

player=instance_create_depth(0,0,-50,Obj_player);
ag_hurt=player.ag_hurt;ag_actor=player.ag_actor;
world=instance_create_depth(0,0,1000,Obj_world);
ag_background=world.ag_background;
hud=instance_create_depth(0,0,-900,Obj_hud);
ui=instance_create_depth(0,0,-1000,Obj_ui);
