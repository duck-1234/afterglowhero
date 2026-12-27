/// Geometry is configured by its room layer name and editor scale.
g=noone;
xx=x;yy=y;
ww=sprite_get_width(sprite_index)*abs(image_xscale);
hh=sprite_get_height(sprite_index)*abs(image_yscale);
var _layer_name=layer_get_name(layer);
oneway=(string_pos("_Ground",_layer_name)==0 && string_pos(" · Ground",_layer_name)==0);
