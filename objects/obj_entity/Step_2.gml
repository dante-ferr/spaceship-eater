/// @description Insert description here
// You can write your code in this editor

wall_collision = noone

var spr = sprite_index
var sep_right = sprite_get_width(spr) - sprite_get_xoffset(spr)
var sep_left = sprite_get_xoffset(spr)
var sep_top = sprite_get_yoffset(spr)
var sep_bottom = sprite_get_height(spr) - sprite_get_yoffset(spr)

var speed_div = 10
if (collision = true)
{
	repeat(abs(hspd) * speed_div)
	{
		var wall = instance_place(x + sign(hspd), y, obj_collisor) ||
		(room_limit_collision = true &&
		(x + sep_right * sign(hspd) > room_width || x + sign(hspd) * sep_left < 0))
		if (wall)
		{
			wall_collision = wall
			hspd = 0
		}
		else
		{
			x += sign(hspd) / speed_div
		}
	}
	repeat(abs(vspd) * speed_div)
	{
		var wall = instance_place(x, y + sign(vspd), obj_collisor) ||
		(room_limit_collision = true &&
		(y + sep_bottom * sign(vspd) > room_height || y + sep_top * sign(vspd) < 0))
		if (wall)
		{
			wall_collision = wall
			vspd = 0
		}
		else
		{
			y += sign(vspd) / speed_div
		}
	}
}
else
{
	x += hspd
	y += vspd
}

if (push_timer > 0)
{
	push_timer --
	hspd = lengthdir_x(push_strength, push_dir)
	vspd = lengthdir_y(push_strength, push_dir)
}