/// @description Insert description here
// You can write your code in this editor

switch(global.current_zone)
{
	case "Space":
		current_wall = noone
		
		break
	
	case "Asteroids":
		current_wall = spr_asteroid_wall
		wall_max_height = 2
		bg_obj_frames = [0, 6]
		chance_create_bgo = 1.5
		
		break
		
	case "Spaceships":
		current_wall = spr_metal_wall
		wall_max_height = 3
		bg_obj_frames = [7, 12]
		chance_create_bgo = .65
		
		break
}

if (global.current_zone = "Asteroids" || global.current_zone = "Spaceships")
{
	if (global.next_grid < next_grid_max) global.next_grid += abs(global.general_vspd)
	if (global.next_grid >= next_grid_max)
	{
		global.next_grid -= next_grid_max
		
		for (var i = 0; i < 2; i ++)
		{
			if (wall_count[i] != 1)
			{
				var chance_start_wall = 1
				var chance_end_wall = 35
				var chance = draw_with_chance([chance_start_wall, chance_end_wall])
				wall_count[i] = 0
				creating_wall[i] = !chance
			}
		
			if (creating_wall[i] = true)
			{
				if (set_wall_height[i] = true)
				{
					set_wall_height[i] = false
					global.wall_height[i] = irandom_range(1, wall_max_height)
				}
				
				wall_count[i] ++
				var tile_y = global.wall_creation_y - global.next_grid
				for (var j = 0; j < global.wall_height[i]; j ++)
				{
					var wall_extreme_x = room_width * i - global.wall_size * i
					var tile_x = wall_extreme_x + j * global.wall_size * sign(room_width / 2 - wall_extreme_x)
					
					var wall = instance_create_layer(tile_x, tile_y, "Walls", obj_wall)
					wall.sprite_index = current_wall
				}
			}
			else
			{
				set_wall_height[i] = true
				global.wall_height[i] = 0
			}
		}
	}
	
	var chance = random(100)

	if (chance < chance_create_bgo)
	{
		var max_div = 3
		var spawn_list = ds_list_create()
		
		var spr = spr_bg_objects
		var sep_right = sprite_get_width(spr) - sprite_get_xoffset(spr)
		var sep_left = sprite_get_xoffset(spr)
		var sep_top = sprite_get_yoffset(spr)
		var sep_bottom = sprite_get_height(spr) - sprite_get_yoffset(spr)
		
		var yy = room_height + sep_top
		for (var i = 0; i < room_width / max_div; i ++)
		{
			var xx = i * max_div
			if (collision_rectangle(xx - sep_left, yy - sep_top, xx + sep_right, yy + sep_bottom,
			obj_bg_objects, 1, 0) = noone)
			{
				ds_list_add(spawn_list, xx)
			}
		}
		
		var list_size = ds_list_size(spawn_list)
		if (list_size > 0)
		{
			var bgo = instance_create_layer(ds_list_find_value(spawn_list, irandom(list_size - 1)), yy, "Background_objects", obj_bg_objects)
			bgo.image_index = irandom_range(bg_obj_frames[0], bg_obj_frames[1])
		}
		
		ds_list_destroy(spawn_list)
	}
}

//var camera = view_camera[0]

/*if (room != rm_level_0 && room != rm_menu)
{*/
	//Bg0
	var bg0 = layer_get_id("Background_0")
	layer_vspeed(bg0, global.general_vspd * .05)
	
	//Bg1
	var bg1 = layer_get_id("Background_1")
	layer_vspeed(bg1, global.general_vspd * .1)
	
	//Bg2
	var bg2 = layer_get_id("Background_2")
	layer_vspeed(bg2, global.general_vspd * .2)
//}