/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (timer_attack > 0) timer_attack --
else
{
	timer_attack = timer_attack_max
	
	var shot = instance_create_depth(x, y, depth + global.shot_depth, obj_enemy_shot)
	shot.goal_x = x + hspd
	shot.goal_y = y + vspd
	
	shot.spd = shot_spd
}