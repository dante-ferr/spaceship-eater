/// @description Insert description here
// You can write your code in this editor

var paras = obj_parasite
var len = 4
var dir = paras.angle - 90 + tent_id * 180
var const_x = paras.x + lengthdir_x(len, dir)
var const_y = paras.y + lengthdir_y(len, dir)

var cam_x = camera_get_view_x(view_camera[0])
var cam_y = camera_get_view_y(view_camera[0])
var cam_w = camera_get_view_width(view_camera[0])
var cam_h = camera_get_view_height(view_camera[0])

var tip_x = x + lengthdir_x(image_xscale, dir)
var tip_y = y + lengthdir_y(image_yscale, dir)

x = const_x
y = const_y

image_angle = point_direction(x, y, goal_x, goal_y)
image_xscale += t_spd

image_alpha = paras.image_alpha

if (t_spd > 0)
{
	var dist = sqrt(sqr(xstart - goal_x) + sqr(ystart - goal_y))
	
	var len = image_xscale
	var dir = image_angle
	if (image_xscale > dist + 10 || place_meeting(x, y, obj_wall) ||
	tip_x < cam_x || tip_x > cam_x + cam_w || tip_y < cam_y || tip_y > cam_y + cam_h)
	{
		t_spd = tentacle_return_spd
	}
}
else if (image_xscale < 1)
{
	paras.hspd = 0
	paras.vspd = 0
	
	instance_destroy()
	if (instance_exists(other_tentacle)) instance_destroy(other_tentacle)
}

if (instance_exists(target_enemy))
{
	goal_x = target_enemy.x
	goal_y = target_enemy.y
}

if (instance_exists(other_tentacle))
{
	if (instance_exists(other_tentacle.target_enemy))
	{
		var amount = .5
		goal_x = lerp(goal_x, other_tentacle.goal_x, amount)
		goal_y = lerp(goal_y, other_tentacle.goal_y, amount)
		target_enemy = other_tentacle.target_enemy
	}
	if (instance_exists(target_enemy) = false)
	{
		paras.tentacle_attack = false
		var enemy_col = instance_place(x, y, obj_enemy_dad)
		if (enemy_col != noone)
		{
			var cam_x = camera_get_view_x(view_camera[0])
			var cam_y = camera_get_view_y(view_camera[0])
			var cam_w = camera_get_view_width(view_camera[0])
			var cam_h = camera_get_view_height(view_camera[0])
			
			var spr_sep = sprite_get_width(object_get_sprite(enemy_col)) / 2
			var my_spr_sep = sprite_get_width(spr_parasite_head) / 2
			var ec_x = enemy_col.x
			var ec_y = enemy_col.y
			//show_message(enemy_col.y > cam_y + global.min_turret_y)
			var enemy_col_wall_contact = collision_rectangle(ec_x - spr_sep, ec_y - spr_sep, ec_x + spr_sep, ec_y + spr_sep, obj_wall, false, 0)
			var ec_pos_paras_wall_contact = collision_rectangle(ec_x - my_spr_sep, ec_y - my_spr_sep, ec_x + my_spr_sep, ec_y + my_spr_sep, obj_wall, false, 0)
			if (enemy_col.can_be_eaten = true && 
			enemy_col_wall_contact = noone && ec_pos_paras_wall_contact = noone &&
			enemy_col.x > cam_x + spr_sep && enemy_col.x < cam_x + cam_w - spr_sep &&
			enemy_col.y > cam_y + spr_sep && enemy_col.y < cam_y + cam_h - spr_sep &&
			(enemy_col.object_index != obj_turret || enemy_col.y > cam_y + global.min_turret_y))
			{
				t_spd = tentacle_return_spd
				target_enemy = enemy_col
				target_enemy.collision = true
				target_enemy.auto_angle = false
				target_enemy.spd_mult = 0
				if (target_enemy.object_index != obj_turret)
				{
					target_enemy.following_parasite_vspd = true
					target_enemy.spd_mult = 0
				}
				target_enemy.timer_attack = target_enemy.timer_attack_max
		
				target_enemy.being_eaten = true
				obj_parasite.target_enemy = target_enemy
				obj_parasite.tentacle_attack = true
			}
		}
	}
}