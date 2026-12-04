/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (timer_attack > 0) timer_attack --
else if (x > 0 && x < room_width && y > global.attack_stop_y)
{
	timer_attack = timer_attack_max
	
	var shot_x = [x + lengthdir_x(5, image_angle + 90), x + lengthdir_x(5, image_angle - 90)]
	var shot_y = [y + lengthdir_y(5, image_angle + 90), y + lengthdir_y(5, image_angle - 90)]
	for (var i = 0; i < 2; i ++)
	{
		var shot = instance_create_depth(shot_x[i], shot_y[i], depth + global.shot_depth, obj_enemy_shot)
		/*shot.goal_x = noone
		shot.goal_y = noone*/
		//show_message(lengthdir_x(100, image_angle))
		//show_message(lengthdir_y(100, image_angle))
		shot.goal_x = shot_x[i] + lengthdir_x(100, image_angle)
		shot.goal_y = shot_y[i] + lengthdir_y(100, image_angle)
		shot.creator = self
		
		shot.spd = shot_spd
		
		audio_play_sound(snd_enemy_shot, 10, false)
	}
}	