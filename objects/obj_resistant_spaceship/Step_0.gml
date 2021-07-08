/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (timer_attack > 0) timer_attack --
else
{
	timer_attack = timer_attack_max
	
	var shot_x = [x + lengthdir_x(5, image_angle + 90), x + lengthdir_x(5, image_angle - 90)]
	var shot_y = [y + lengthdir_y(5, image_angle + 90), y + lengthdir_y(5, image_angle - 90)]
	for (var i = 0; i < 2; i ++)
	{
		var shot = instance_create_depth(shot_x[i], shot_y[i], depth + global.shot_depth, obj_enemy_shot)
		shot.goal_x = x + hspd
		shot.goal_y = y + vspd
		
		shot.spd = shot_spd
	}
}	