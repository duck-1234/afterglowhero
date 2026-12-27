g=instance_find(Obj_game,0);
var _zones=["city","factory","laboratory","ruins"];
bg_sky=array_create(4,noone);bg_far=array_create(4,noone);bg_mid=array_create(4,noone);bg_near=array_create(4,noone);
for(var _i=0;_i<4;_i++) {
 var _z=_zones[_i];
 bg_sky[_i]=sprite_add(working_directory+"assetpack/07_backgrounds/"+_z+"/bg_"+_z+"_sky.png",1,false,false,0,0);
 bg_far[_i]=sprite_add(working_directory+"assetpack/07_backgrounds/"+_z+"/bg_"+_z+"_far.png",1,false,false,0,0);
 bg_mid[_i]=sprite_add(working_directory+"assetpack/07_backgrounds/"+_z+"/bg_"+_z+"_mid.png",1,false,false,0,0);
 bg_near[_i]=sprite_add(working_directory+"assetpack/07_backgrounds/"+_z+"/bg_"+_z+"_near.png",1,false,false,0,0);
}

ag_background = function(_stage,_camera) {
    var _idx=clamp(_stage-1,0,3);
    draw_clear(make_color_rgb(9,12,25));
    var _layers=[bg_sky[_idx],bg_far[_idx],bg_mid[_idx],bg_near[_idx]];
    var _rates=[0,0.15,0.35,0.7];
    var _heights=[664,644,624,604];
    for(var _l=0;_l<4;_l++) {
        var _spr=_layers[_l];
        if(sprite_exists(_spr)) {
            var _h=_heights[_l];
            var _offset=floor(_camera*_rates[_l]);
            var _ox=-(((_offset mod 960)+960) mod 960);
            draw_sprite_stretched(_spr,0,_ox,540-_h,960,_h);
            draw_sprite_stretched(_spr,0,_ox+960,540-_h,960,_h);

        }
    }
};