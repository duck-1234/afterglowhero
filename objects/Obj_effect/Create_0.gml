g=instance_find(Obj_game,0);
if(!variable_instance_exists(id,"colour")) colour=g.col_gold;
if(!variable_instance_exists(id,"fx_spr")) fx_spr=-1;
if(!variable_instance_exists(id,"fx_scale")) fx_scale=1;
if(!variable_instance_exists(id,"fx_angle")) fx_angle=0;
if(!variable_instance_exists(id,"fx_frame")) fx_frame=0;
dx=random_range(-4,4);dy=random_range(-5,1);life=irandom_range(15,32);
