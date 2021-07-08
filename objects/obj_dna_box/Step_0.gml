/// @description Insert description here
// You can write your code in this editor

if (position_meeting(x, y, obj_parasite))
{
	going_to_goal = true
}

if (going_to_goal = true)
{
	global.general_vspd = lerp(global.general_vspd, 0, .22)
	
	x = lerp(x, room_width / 2, .2)
	y = lerp(y, room_height / 2, .2)
}

if (abs(x - goal_x) < 2 && abs(y - goal_y))
{
	global.show_powers_menu = true
}

if (abs(pm_y - room_border_sep) < 3)
{
	alarm[0] = alarm_0_time
}