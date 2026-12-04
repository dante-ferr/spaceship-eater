/// @description Insert description here
// You can write your code in this editor

event_inherited()
var amount = .2
x = lerp(x, obj_factory.x + const_x, amount)
y = lerp(y, obj_factory.y + const_y, amount)

image_angle += angle_difference(point_direction(x, y, obj_parasite.x, obj_parasite.y), image_angle) * .1

if (timer_attack > 0) timer_attack --
else
{
	timer_attack = timer_attack_max
	
	var shot_numb = 8
	var shot_ang = 130
	for (var i = 0; i < shot_numb; i ++)
	{
		var len = 30
		var dir = image_angle - shot_ang / 2 + (i * (shot_ang / shot_numb))
		var xx = x + lengthdir_x(len, dir)
		var yy = y + lengthdir_y(len, dir)
		var shot = instance_create_depth(xx, yy, depth + global.shot_depth, obj_enemy_shot)
		shot.goal_x = x + lengthdir_x(len * 10, dir)
		shot.goal_y = y + lengthdir_y(len * 10, dir)
		shot.spd = shot_spd
	}
	
	x += lengthdir_x(14, image_angle + 180)
	y += lengthdir_y(14, image_angle + 180)
	
	global.shake_time = 3
	global.shake_power = 2
	
	var steam = instance_create_depth(x + lengthdir_x(16, image_angle), y + lengthdir_y(16, image_angle), depth - 1, obj_shot_steam)
	steam.image_angle = image_angle
	
	audio_play_sound(snd_enemy_bomb, 10, false)
}