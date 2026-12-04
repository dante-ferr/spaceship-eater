/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (y < -sprite_height * 2)
{
	instance_destroy()
}

var add = 8
var right_c = position_meeting(x + global.wall_size + add, y + add, obj_wall) || (x >= room_width - global.wall_size)
var left_c = position_meeting(x - 1 - add, y + add, obj_wall) || (x <= global.wall_size)
var top_c = position_meeting(x + add, y - 1 - add, obj_wall)
var bottom_c = position_meeting(x + add, y + global.wall_size + add, obj_wall)

/*if (y > room_height)
{*/
	if (right_c && left_c && top_c && bottom_c) image_index = 4 //Inside wall
	else if (!right_c && left_c && top_c && bottom_c) image_index = 5 //Right
	else if (right_c && !left_c && top_c && bottom_c) image_index = 3 //Left
	else if (right_c && left_c && !top_c && bottom_c) image_index = 1 //Top
	else if (right_c && left_c && top_c && !bottom_c) image_index = 7 //Bottom
	else if (!right_c && left_c && top_c && !bottom_c) image_index = 8 //Bottom right
	else if (right_c && !left_c && !top_c && bottom_c) image_index = 0 //Top left
	else if (right_c && !left_c && top_c && !bottom_c) image_index = 6 //Bottom left
	else if (!right_c && left_c && !top_c && bottom_c) image_index = 2 //Top right
	//else show_debug_message("A")
//}

if (place_meeting(x, y + global.general_vspd, obj_parasite))
{
	obj_parasite.y += global.general_vspd
}

