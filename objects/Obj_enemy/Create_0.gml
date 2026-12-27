g=instance_find(Obj_game,0);
if(!variable_instance_exists(id,"kind")) kind=0;
xx=x;yy=466;home=x;maxhp=36+g.stage*9+(kind==1?12:0);hp=maxhp;
cd=irandom_range(40,90);hit=0;age=0;dash=0;dashdir=1;
move_speed=1.2+g.stage*0.12;contact_damage=13+g.stage*2;projectile_speed=4;
array_push(g.enemies,id);
