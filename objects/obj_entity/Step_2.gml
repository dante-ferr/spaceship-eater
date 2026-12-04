/// @description Insert description here
// You can write your code in this editor

wall_collision = noone

sprite_sep(sprite_index)

var cam_x = camera_get_view_x(view_camera[0])
var cam_y = camera_get_view_y(view_camera[0])
var cam_w = camera_get_view_width(view_camera[0])
var cam_h = camera_get_view_height(view_camera[0])

var speed_div = 10
if (collision = true)
{
	repeat(abs(hspd) * speed_div)
	{
		var wall = instance_place(x + sign(hspd), y, obj_collisor) ||
		(room_limit_collision = true &&
		(x + sep_right * sign(hspd) > cam_x + cam_w || x + sign(hspd) * sep_left < cam_x))
		if (wall)
		{
			wall_collision = wall
			hspd = 0
		}
		else
		{
			x += sign(hspd) / speed_div * spd_mult
		}
	}
	repeat(abs(vspd) * speed_div)
	{
		var wall = instance_place(x, y + sign(vspd), obj_collisor) ||
		(room_limit_collision = true &&
		(y + sep_bottom * sign(vspd) > cam_y + cam_h || y + sep_top * sign(vspd) < cam_y))
		if (wall)
		{
			wall_collision = wall
			vspd = 0
		}
		else
		{
			y += sign(vspd) / speed_div * spd_mult
		}
	}
}
else
{
	x += hspd * spd_mult
	y += vspd * spd_mult
}

if (push_timer > 0)
{
	push_timer --
	hspd = lengthdir_x(push_strength, push_dir)
	vspd = lengthdir_y(push_strength, push_dir)
}