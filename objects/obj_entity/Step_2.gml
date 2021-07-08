/// @description Insert description here
// You can write your code in this editor

wall_collision = noone

var speed_div = 10
if (collision = true)
{
	repeat(abs(hspd) * speed_div)
	{
		var wall = instance_place(x + sign(hspd), y, obj_collisor)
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
		var wall = instance_place(x, y + sign(vspd), obj_collisor)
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