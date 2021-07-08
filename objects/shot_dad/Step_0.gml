/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (wall_collision = true)
{
	wall_collision = false
	
	instance_destroy()
}

if (set_spd = true)
{
	set_spd = false
	
	hspd = lengthdir_x(spd, point_direction(x, y, goal_x, goal_y))
	vspd = lengthdir_y(spd, point_direction(x, y, goal_x, goal_y))
}