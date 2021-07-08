/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (timer_attack > 0) timer_attack --
else
{
	timer_attack = timer_attack_max
	
	var shot = instance_create_depth(x, y, depth + global.shot_depth, obj_enemy_shot)
	shot.goal_x = obj_parasite.x
	shot.goal_y = obj_parasite.y
	
	shot.spd = shot_spd
}