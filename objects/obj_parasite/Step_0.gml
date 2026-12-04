/// @description Insert description here
// You can write your code in this editor

event_inherited()

eat_damage = eat_damage_start + global.powers[# 0, 5] * global.powers[# 0, 2]
shot_damage = shot_damage_start + global.powers[# 1, 5] * global.powers[# 1, 2]
max_hp = max_hp_start + global.powers[# 2, 5] * global.powers[# 2, 2] * global.powers[# 2, 3]
//hp = max_hp
spd = spd_start + global.powers[# 3, 5] * global.powers[# 3, 2] * global.powers[# 3, 3]
assistant_shot_damage = assistant_shot_damage_start + global.powers[# 4, 5] * global.powers[# 4, 2]
explosive_virus_damage = explosive_virus_damage_start + global.powers[# 5, 5] * global.powers[# 5, 2]
flesh_bomb_damage = flesh_bomb_damage_start + global.powers[# 6, 5] * global.powers[# 6, 2]
gas_damage = gas_damage_start + global.powers[# 7, 5] * global.powers[# 7, 2]

var cam_w = camera_get_view_width(view_camera[0])
var cam_h = camera_get_view_height(view_camera[0])
var cam_x = camera_get_view_x(view_camera[0])
var cam_y = camera_get_view_y(view_camera[0])

if (timer_immune > 0)
{
	timer_immune --
	if (timer_immune_dis > 0)
	{
		timer_immune_dis --
	}
	else
	{
		immune_dis = !immune_dis
		timer_immune_dis = timer_immune_dis_max
	}
	if (immune_dis = true) flash_alpha = .6
	else flash_alpha = 0
	
}
else
{
	flash_alpha = 0
}

/*
if (set_stats = true)
{
	set_stats = false
	
	set_stats_again()
	hp = max_hp
}*/

var right = keyboard_check(ord("D"))
var left = keyboard_check(ord("A"))
var top = keyboard_check(ord("W"))
var bottom = keyboard_check(ord("S"))

var h_spd = (right - left) * spd
var v_spd = (bottom - top) * spd

var click = mouse_check_button_pressed(mb_left)

if (!instance_exists(target_enemy))
{
	if (v_spd < 0) v_spd += global.general_vspd
		
	hspd = lerp(hspd, h_spd, .05)
	vspd = lerp(vspd, v_spd, .05)
}

if (create_assistant = true && global.powers[# 4, 3])
{
	create_assistant = false
	
	instance_create_layer(x, y, layer, obj_parasite_assistant)
}

if (global.powers[# 7, 3] = true && eating_target = false)
{
	if (timer_create_gas > 0) timer_create_gas --
	else if (distance_to_object(obj_poisonous_gas) > 50)
	{
		timer_create_gas = timer_create_gas_max
		instance_create_depth(x, y, depth + 10, obj_poisonous_gas)
	}
}
//show_debug_message(tentacle_attack)
if (tentacle_attack = false)
{
	for (var i = 0; i < 3; i ++)
	{
		if (keyboard_check_pressed(ord(string(i + 1)))) global.current_attack = i
	}
	if (keyboard_check_pressed(vk_shift))
	{
		if (global.current_attack = 2) global.current_attack = 0
		else
		{
			global.current_attack ++
		}
	}
	if (mouse_wheel_up())
	{
		global.current_attack --
		if (global.current_attack < 0) global.current_attack = 2
	}
	if (mouse_wheel_down())
	{
		global.current_attack ++
		if (global.current_attack > 2) global.current_attack = 0
	}
	
	/*
	if (keyboard_check_pressed(ord("1"))) global.current_attack = 0
	if (keyboard_check_pressed(ord("2"))) global.current_attack = 1
	if (keyboard_check_pressed(ord("3"))) global.current_attack = 2*/
}

var dna = obj_dna_box
var dna_box_exists = instance_exists(dna) && (dna.going_to_goal = true || global.show_powers_menu = true)
//show_debug_message(dna_box_exists)
if (dna_box_exists = true)
{
	x = lerp(x, dna.x, .03)
	y = lerp(y, dna.y - 20, .03)
}
if (dna_box_exists = true || global.showing_tutorial = true)
{
	hspd = 0
	vspd = 0
}
else
{
	switch(global.current_attack)
	{
		#region Tentacle Attack
		case 0:
			if (timer_tentacle_attack > 0) timer_tentacle_attack --
			else if (click = true && tentacle_attack = false && global.powers[# 0, 3] = true)
			{
				timer_tentacle_attack = timer_tentacle_attack_max
				tentacle_attack = true
				var last_tentacle = noone
				var max_tentacle_length = room_width / 3.4
				for (var i = 0; i < 2; i ++)
				{
					var dir = point_direction(x, y, mouse_x, mouse_y)
					tentacle_goal_x = x + lengthdir_x(max_tentacle_length, dir) //clamp(mouse_x, x - max_tentacle_length, x + max_tentacle_length)
					tentacle_goal_y = y + lengthdir_y(max_tentacle_length, dir) //clamp(mouse_y, y - max_tentacle_length, y + max_tentacle_length)
					
					var tent = instance_create_depth(x, y, depth + 1, obj_parasite_tentacle)
					tent.goal_x = tentacle_goal_x
					tent.goal_y = tentacle_goal_y
					tent.tentacle_spd = tentacle_spd
					tent.tentacle_return_spd = tentacle_return_spd
					tent.t_spd = tentacle_spd
					tent.tent_id = i
					if (instance_exists(last_tentacle))
					{
						tent.other_tentacle = last_tentacle
						last_tentacle.other_tentacle = tent
					}
			
					last_tentacle = tent
				}
		
				push_obj(5, 4, point_direction(x, y, mouse_x, mouse_y) + 180)
				audio_play_sound(snd_tentacle_attack, 10, false)
			}
	
			if (instance_exists(target_enemy))
			{
				tentacle_attack = true
				var spee = sqrt(sqr(hspd) + sqr(vspd))
				var dir = point_direction(x, y, target_enemy.x, target_enemy.y)
				if (eating_target = false)
				{
					if (distance_to_object(target_enemy) > spee)
					{
						var len = -tentacle_return_spd
						hspd = lengthdir_x(len, dir)
						vspd = lengthdir_y(len, dir)
					}
					else
					{
						x = target_enemy.x
						y = target_enemy.y
						eating_target = true
					}
				}
		
				if (eating_target = true)
				{
					hspd = lerp(hspd, target_enemy.x - x, .2)
					vspd = lerp(vspd, target_enemy.y - y, .2)
			
					if (target_enemy.hp > 0)
					{
						///show_message(eat_time)
						var len = .2
						if (eat_time > 0)
						{
							eat_time --
						}
						else
						{
							damage_to_enemy(eat_damage, false)
							eat_time = eat_time_max
							hp += eat_damage / 4.2
							if (target_enemy.hp > 0) push_obj(1, 3, random(360))
							audio_play_sound(snd_parasite_eat, 10, false)
						}
					}
				}
			}
			if ((!instance_exists(target_enemy) && tentacle_attack = true) || (instance_exists(target_enemy) &&
			(target_enemy.hp <= 0 || ((target_enemy.object_index = obj_turret ||
			target_enemy.wall_collision != noone) && target_enemy.y < cam_y + global.min_turret_y))))
			{
				var stren = 3.3
				if (right || left || top || bottom)
				{
					hspd = (right - left) * stren
					vspd = (bottom - top) * stren
				}
				else
				{
					push_obj(1, stren, image_angle + 180)
				}
					
				eat_time = eat_time_max
				tentacle_attack = false
				eating_target = false
				
				if (instance_exists(target_enemy))
				{
					target_enemy.spd_mult = 1
					target_enemy.collision = false
					target_enemy.auto_angle = true
					target_enemy.following_parasite_vspd = false
					target_enemy.being_eaten = false
					target_enemy.spd_mult = 1
				}
				target_enemy = noone
			}
			break
			#endregion
		
		#region Shot
		case 1:
			var shot_price = shot_damage_start / 5.35
			if (timer_shot > 0) timer_shot --
			else if (click = true && global.powers[# 1, 3] = true && hp > shot_price &&
			tentacle_attack = false)
			{
				timer_shot = timer_shot_max
				var len = 50
				var dir = point_direction(x, y, mouse_x, mouse_y)
			
				var shot = instance_create_depth(x, y, depth + global.shot_depth, obj_parasite_shot)
				shot.goal_x = x + lengthdir_x(len, dir)
				shot.goal_y = y + lengthdir_y(len, dir)
				shot.damage = shot_damage
				shot.spd = shot_spd
				shot.creator = self
			
				hp -= shot_price
				push_obj(1, 3, dir + 180)
				audio_play_sound(snd_parasite_shot, 10, false)
			}
			break
		#endregion
		
		#region Flesh Bomb
		case 2:
			var shot_price = flesh_bomb_damage_start / 5
			if (timer_shot > 0) timer_shot --
			else if (click = true && global.powers[# 6, 3] = true && hp > shot_price &&
			tentacle_attack = false)
			{
				timer_shot = timer_shot_max
				var len = 50
				var dir = point_direction(x, y, mouse_x, mouse_y)
			
				var shot = instance_create_depth(x, y, depth + global.shot_depth, obj_parasite_bomb)
				shot.goal_x = x + lengthdir_x(len, dir)
				shot.goal_y = y + lengthdir_y(len, dir)
				shot.damage = flesh_bomb_damage
				shot.spd = shot_spd
				shot.creator = self
			
				hp -= shot_price
				push_obj(1, 3, dir + 180)
				audio_play_sound(snd_parasite_shot, 10, false)
			}	
			break
		#endregion
	}
}

if (tentacle_attack = false)
{
	angle += angle_difference(point_direction(x, y, mouse_x, mouse_y), angle) * .2
}
else if (eating_target = true)
{
	angle = point_direction(x, y, tentacle_goal_x, tentacle_goal_y)
}

sprite_sep(sprite_index)

if ((y - sep_top < 0 && place_meeting(x, y + sep_bottom, obj_wall)) || hp <= 0 ||
global.khilor_spaceship_hp <= 0)
{
	defeated = true
}

if (defeated = true)
{
	image_alpha = 0
	
	if (create_defeated_explosion = true)
	{
		create_defeated_explosion = false
		
		instance_create_depth(x, y, depth + global.explosion_depth, obj_death_explosion)
		alarm[0] = 120
	}
}

//if (instance_exists(wall_collision)) push_obj(2, 5, point_direction(x, y, wall_collision.x, wall_collision.y) + 180)

image_angle = angle