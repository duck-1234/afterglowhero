/// Smooth, shadowed lettering; restore crisp sprite sampling afterward.
function ag_text(_x,_y,_s,_colour) {
    var _filter=gpu_get_texfilter();
    gpu_set_texfilter(true);
    draw_set_colour(make_color_rgb(7,11,20));
    draw_text(_x+1,_y+2,_s);
    draw_set_colour(_colour);
    draw_text(_x,_y,_s);
    gpu_set_texfilter(_filter);
}
function ag_text_ext(_x,_y,_s,_sep,_width,_colour) {
    var _filter=gpu_get_texfilter();
    gpu_set_texfilter(true);
    draw_set_colour(make_color_rgb(7,11,20));
    draw_text_ext(_x+1,_y+2,_s,_sep,_width);
    draw_set_colour(_colour);
    draw_text_ext(_x,_y,_s,_sep,_width);
    gpu_set_texfilter(_filter);
}
function ag_box(_x,_y,_w,_h,_colour) {draw_set_colour(_colour);draw_rectangle(_x,_y,_x+_w,_y+_h,false);}
function ag_bar(_x,_y,_w,_h,_v,_max,_colour) {
    ag_box(_x,_y,_w,_h,make_color_rgb(38,44,62));
    ag_box(_x,_y,_w*clamp(_v/max(1,_max),0,1),_h,_colour);
}
