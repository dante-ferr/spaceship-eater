/// @description Insert description here
// You can write your code in this editor

y += global.general_vspd

var const_x = turret.x + 26 * turret.image_xscale
var const_y = turret.y + 8

if (set_start_pos = true)
{
	set_start_pos = false
	
	x = const_x
	y = const_y
}

if (instance_exists(turret) = false) instance_destroy()

var amount = .2
x = lerp(x, const_x, amount)
y = lerp(y, const_y, amount)

image_angle += angle_difference(point_direction(x, y, obj_parasite.x, obj_parasite.y), image_angle) * .1

if (timer_shot > 0) timer_shot --
else if (x > 0 && x < room_width && y > global.attack_stop_y)
{
	timer_shot = timer_shot_max
	
	var shot = instance_create_depth(x, y, depth + global.shot_depth, obj_enemy_big_shot)
	shot.goal_x = x + lengthdir_x(30, image_angle)
	shot.goal_y = y + lengthdir_y(30, image_angle)
	
	shot.spd = shot_spd
	
	x += lengthdir_x(8, image_angle + 180)
	y += lengthdir_y(8, image_angle + 180)
	
	var steam = instance_create_depth(x + lengthdir_x(16, image_angle), y + lengthdir_y(16, image_angle), depth - 1, obj_shot_steam)
	steam.image_angle = image_angle
}