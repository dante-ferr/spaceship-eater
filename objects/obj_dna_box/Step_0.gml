/// @description Insert description here
// You can write your code in this editor

if (distance_to_object(obj_parasite) < 37 && going_to_goal = false && global.show_powers_menu = false)
{
	going_to_goal = true
}

if (global.first_dna_box = true && y < goal_y)
{
	global.general_vspd = 0
}

if (going_to_goal = true)
{
	global.general_vspd = 0
	
	x = lerp(x, goal_x, .05)
	y = lerp(y, goal_y, .05)
	
	image_speed += .01
	
	if (abs(x - goal_x) < 2 && abs(y - goal_y) < 2)
	{
		var my_powers_size = ds_list_size(global.available_powers)
		for (var i = 0; i < my_powers_size; i ++)
		{
			var len = 30
			var dir = 360 / my_powers_size * i
			var xx = x + lengthdir_x(len, dir)
			var yy = y + lengthdir_y(len, dir)
			var pb = instance_create_layer(x, y, layer, obj_powers_button)
			pb.image_index = ds_list_find_value(global.available_powers, i)
			pb.goal_x = xx
			pb.goal_y = yy
			pb.dna_b = self
		}
		
		instance_create_depth(x, y, depth + global.explosion_depth, obj_dna_box_explosion)
		image_alpha = 0
		
		//show_message("")
		going_to_goal = false
		global.show_powers_menu = true
	}
}

//show_message(pm_y_goal)
if (abs(pm_y - pm_y_goal) < 3 && set_alarm_0 = true)
{
	pm_height = pm_height_goal
	pm_y = pm_y_goal
	set_alarm_0 = false
	alarm[0] = alarm_0_time
}

resume_play_cond = global.show_powers_menu = true &&
(global.first_dna_box = false || ds_list_size(global.available_powers) = 0)
if (resume_play_cond = true)
{
	if (keyboard_check_pressed(vk_escape))
	{
		global.general_vspd = global.general_vspd_start
		global.show_powers_menu = false
		global.first_dna_box = false
		ds_list_clear(global.available_powers)
		
		instance_destroy()
	}
}

if (y < -20) instance_destroy()

y += global.general_vspd