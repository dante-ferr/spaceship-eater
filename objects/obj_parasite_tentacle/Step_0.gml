/// @description Insert description here
// You can write your code in this editor

var paras = obj_parasite
var len = 4
var dir = paras.image_angle - 90 + tent_id * 180
var const_x = paras.x + lengthdir_x(len, dir)
var const_y = paras.y + lengthdir_y(len, dir)

x = const_x
y = const_y

image_angle = point_direction(x, y, goal_x, goal_y)
image_xscale += t_spd

image_alpha = paras.image_alpha

if (t_spd > 0)
{
	var dist = sqrt(sqr(xstart - goal_x) + sqr(ystart - goal_y))
	
	if (image_xscale > dist + 10 || position_meeting(x, y, obj_wall))
	{
		t_spd = tentacle_return_spd
	}
}
else if (image_xscale < 1)
{
	paras.hspd = 0
	paras.vspd = 0
	
	if (target_enemy = noone) paras.tentacle_attack = false
	
	instance_destroy()
}

if (target_enemy != noone)
{
	goal_x = target_enemy.x
	goal_y = target_enemy.y
}

if (instance_exists(other_tentacle))
{
	if (other_tentacle.target_enemy != noone)
	{
		var amount = .5
		goal_x = lerp(goal_x, other_tentacle.goal_x, amount)
		goal_y = lerp(goal_y, other_tentacle.goal_y, amount)
		target_enemy = other_tentacle.target_enemy
	}
	else
	{
		var enemy_col = instance_place(x, y, obj_enemy_dad)
		if (enemy_col != noone)
		{
			var spr = object_get_sprite(enemy_col)
			var sep_right = sprite_get_width(spr) - sprite_get_xoffset(spr)
			var sep_left = sprite_get_xoffset(spr)
			var sep_top = sprite_get_yoffset(spr)
			var sep_bottom = sprite_get_height(spr) - sprite_get_yoffset(spr)
			var ec_x = enemy_col.x
			var ec_y = enemy_col.y
			var enemy_col_wall_contact = collision_rectangle(ec_x - sep_left, ec_y - sep_top, ec_x + sep_right, ec_y + sep_bottom, obj_wall, true, 0)
			if (enemy_col.can_be_eaten = true && enemy_col_wall_contact = noone)
			{
				t_spd = tentacle_return_spd
				target_enemy = enemy_col
				obj_parasite.target_enemy = enemy_col
			}
		}
	}
}