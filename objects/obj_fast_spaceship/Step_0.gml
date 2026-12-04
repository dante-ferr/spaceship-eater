/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (timer_attack > 0) timer_attack --
else if (x > 0 && x < room_width && y > global.attack_stop_y)
{
	timer_attack = timer_attack_max
	
	var shot = instance_create_depth(x, y, depth + global.shot_depth, obj_enemy_shot)
	shot.goal_x = obj_parasite.x//x + hspd
	shot.goal_y = obj_parasite.y//y + vspd
	shot.creator = self
	
	shot.spd = shot_spd
	
	audio_play_sound(snd_enemy_shot, 10, false)
}