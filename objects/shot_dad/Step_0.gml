/// @description Insert description here
// You can write your code in this editor

event_inherited()

sprite_sep(sprite_index)
if (instance_exists(wall_collision) || x < -sep_left && x > room_width + sep_right && y < -sep_top && y > room_height + sep_bottom)
{
	instance_destroy()
}

if (target = obj_parasite)
{
	damage_to_parasite(damage)
}
else
{
	damage_to_enemy(damage, true)
}

image_angle = point_direction(x, y, x + hspd, y + vspd)

/*if (goal_x = noone || goal_y = noone)
{
	hspd = lengthdir_x(spd, spaceship.image_angle)
	vspd = lengthdir_y(spd, spaceship.image_angle)
}
else */if (set_spd = true)
{
	set_spd = false
	
	hspd = lengthdir_x(spd, point_direction(x, y, goal_x, goal_y))
	vspd = lengthdir_y(spd, point_direction(x, y, goal_x, goal_y))
}