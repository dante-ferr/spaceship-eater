/// @description Insert description here
// You can write your code in this editor

switch(room)
{
	#region Title Room
	case rm_title:
		
		break
	#endregion
	
	#region Run Room
	case rm_run:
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
		//show_debug_message(global.next_tutorial)
		global.khilor_spaceship_hp = clamp(global.khilor_spaceship_hp, 0, 1000000)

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
		
				sprite_sep(spr_bg_objects)
		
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

		//Timeline
		var tl_mult = run_duration_start / run_duration
		timeline_speed = global.general_vspd / global.general_vspd_start / tl_div * tl_mult
		
		var time_between_dna = (run_duration_start - run_duration_start / 6) / global.dna_box_qtt
		var dna_pos = [floor(timeline_position / time_between_dna) * time_between_dna, ceil(timeline_position / time_between_dna) * time_between_dna]
		var dna_prox
		if (timeline_position < (dna_pos[0] + dna_pos[1]) / 2) dna_prox = timeline_position - dna_pos[0]
		else dna_prox = abs(timeline_position - dna_pos[1])
		//show_debug_message(dna_prox)
		var current_dna = floor(timeline_position / time_between_dna)
		if (timeline_position > 1 && timeline_position < 520)
		{
			if (dna_prox < 8)
			{
				spawning = false
			}
			else
			{
				spawning = true
			}
			if (dna_prox < 3 && current_dna = next_dna)
			{
				sep_right = 0
				sep_left = 0
				sep_top = 0
				sep_bottom = 0

				sprite_sep(spr_dna_box)
				instance_create_layer(room_width / 2, room_height + sep_top, "Dna_box", obj_dna_box)
				next_dna ++
			}
		}

		//Spawning
		if (spawning = true)
		{
			for (var i = 0; i < spawn_objects_qtt; i ++)
			{
				var chance = random(300)
				if (chance < global.spawn_objects[# i, 1])
				{
					var obj = global.spawn_objects[# i, 0]
					var spr = object_get_sprite(obj)
					var spr_sep = sprite_get_width(spr) / 2
					
					var cam_w = camera_get_view_width(view_camera[0])
					var cam_h = camera_get_view_height(view_camera[0])
					var cam_x = camera_get_view_x(view_camera[0])
					var cam_y = camera_get_view_y(view_camera[0])
					
					//sprite_sep(spr)
					switch (global.spawn_objects[# i, 2])
					{
						case 0:
							var max_div = 5
							var spawn_list = ds_list_create()
							
							var spawn_y = cam_y + cam_h + spr_sep
							var wall_sep = global.wall_max_height * global.wall_size
							var spawn_sep = wall_sep + spr_sep
							for (var j = 0; j < (cam_w - spawn_sep * 2) / max_div; j ++)
							{
								var spawn_x = cam_x + spawn_sep + j * max_div
								var x1 = spawn_x - spr_sep
								var y1 = spawn_y - spr_sep
								var x2 = spawn_x + spr_sep
								var y2 = spawn_y + spr_sep
								var enemy_col = collision_rectangle(x1, y1, x2, y2, obj_enemy_dad, true, false)
								var wall_col = collision_rectangle(x1, y1, x2, y2, obj_wall, true, false)
								if (enemy_col = noone && wall_col = noone)
								{
									ds_list_add(spawn_list, spawn_x)
								}
							}
		
							var list_size = ds_list_size(spawn_list)
							if (list_size > 0)
							{
								var xx = ds_list_find_value(spawn_list, irandom(list_size - 1))
								instance_create_layer(xx, spawn_y, "Enemies", obj)
							}
							ds_list_destroy(spawn_list)
							
							break
						
						case 1:
							var spawn_x = [cam_x - spr_sep, random_range(cam_x - spr_sep, cam_x + cam_w + spr_sep), cam_x + cam_w + spr_sep]
							var spawn_y = [random_range(cam_h / 2, cam_y + cam_h + spr_sep), cam_y + cam_h + spr_sep, random_range(cam_h / 2, cam_y + cam_h + spr_sep)]
							var spawn_side = irandom(2)
							
							instance_create_layer(spawn_x[spawn_side], spawn_y[spawn_side], "Enemies", obj)
							
							break
						
						case 2: 
							var surfaces_x = ds_list_create()
							var spawn_y = global.wall_creation_y - global.next_grid
							for (var i = 0; i < 2; i ++)
							{
								var side_xscale = !i * 2 - 1
								var floor_x = room_width * i
								var xx = floor_x + global.wall_height[i] * global.wall_size * side_xscale
								if (global.wall_height[i] > 0 &&
								position_meeting(floor_x + side_xscale, spawn_y + 1, obj_wall_gun) = false &&
								position_meeting(floor_x + side_xscale, spawn_y + 1, obj_tower_chunk) = false)
								{
									ds_list_add(surfaces_x, xx)
								}
							}

							var list_size = ds_list_size(surfaces_x)
							if (list_size > 0)
							{
								var irand = irandom_range(0, list_size - 1)
								var surf_x = ds_list_find_value(surfaces_x, irand)
								var tower_size = irandom_range(2, 4)
								var tower_chunk_width = sprite_get_width(spr_tower_chunk)
								var turret_xscale = sign(room_width / 2 - surf_x)
	
								for (var i = 0; i < tower_size; i ++)
								{
									var xx = surf_x + (i - 1) * tower_chunk_width * turret_xscale
		
									var tower = instance_create_layer(xx, spawn_y, "Enemies", obj_tower_chunk)
									tower.image_xscale = turret_xscale
								}
								
								var spawn_x = surf_x + tower_chunk_width * (tower_size - 1) * turret_xscale
								var turret = instance_create_layer(spawn_x, spawn_y, "Enemies", obj)
								turret.image_xscale = turret_xscale
							}
							ds_list_destroy(surfaces_x)
							break
					}
				}
			}
		}
		break
	#endregion
}