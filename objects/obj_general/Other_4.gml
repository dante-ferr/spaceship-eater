/// @description Insert description here
// You can write your code in this editor

audio_stop_all()

switch(room)
{
	#region Title Room
	case rm_title:
		audio_play_sound(snd_menu, 5, true)
		
		break
	#endregion
	
	#region Run Room
	case rm_run:
		global.game_music = audio_play_sound(snd_game, 5, true)
		
		global.general_vspd_start = -.3375
		global.general_vspd = global.general_vspd_start

		global.current_zone = "Spaceships"

		next_grid_max = 16
		global.next_grid = 0

		creating_wall = [false, false]

		global.wall_size = 16
		current_wall = noone
		global.wall_max_height = 0
		global.wall_height = 0
		wall_count = [0, 0]
		set_wall_height = [true, true]
		global.wall_height = [0, 0]
		global.wall_creation_y = room_height + global.wall_size * 3

		global.explosion_depth = -2
		global.shot_depth = 4
		global.particle_depth = -6

		global.attack_stop_y = 20

		bg_obj_frames = [0, 0]

		sep_right = 0
		sep_left = 0
		sep_top = 0
		sep_bottom = 0
		
		global.khilor_spaceship_max_hp = 500
		global.khilor_spaceship_hp = global.khilor_spaceship_max_hp

		//Coins and dna
		global.first_dna_box = true
		global.dna_box_qtt = 6
		next_dna = 0
		
		ini_open("savedata.ini")
		global.crystals = ini_read_real("coins", "crystals", 0)
		ini_close()
		
		//Powers
		global.power_start_price = 350
		global.power_price_growing = 1.29
		global.dna_box_power_qtt = 2
		global.powers_qtt = 8
		global.level_qtt = 5
		
		global.powers = ds_grid_create(global.powers_qtt, 8)
		global.available_powers = ds_list_create()
		/*
			Name
			Description
			Level
			Being Used
			Text
			Improvement
			Price
			Start Power
		*/
		
		for (var i = 0; i < global.powers_qtt; i ++)
		{
			global.powers[# i, 0] = global.texts[# i * 2, global.language]
			global.powers[# i, 1] = global.texts[# i * 2 + 1, global.language]
	
			ini_open("savedata.ini")
			global.powers[# i, 2] = ini_read_real("powers", "power_" + string(i) + "_level", 1)
			global.powers[# i, 3] = false
			//global.powers[# i, 6] = ini_read_real("powers", "power_" + string(i) + "_price", global.power_start_price)
			ini_close()
		}
		
		reset_power_prices()

		var pr = instance_create_layer(room_width / 2, 40, "Parasite", obj_parasite)
		pr.spd_start = 1.225
		pr.max_hp_start = 100
		pr.hp = pr.max_hp_start
		pr.eat_time_start = 40
		pr.eat_damage_start = 33
		pr.shot_damage_start = 70
		pr.assistant_shot_damage_start = 35
		pr.explosive_virus_damage_start = 12
		pr.flesh_bomb_damage_start = 85
		pr.gas_damage_start = 14

		var pow = 0
		global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
		global.powers[# pow, 5] = pr.eat_damage_start / global.level_qtt
		global.powers[# pow, 7] = pr.eat_damage_start

		var pow = 1
		global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
		global.powers[# pow, 5] = pr.shot_damage_start / global.level_qtt
		global.powers[# pow, 7] = pr.shot_damage_start

		var pow = 2
		global.powers[# pow, 4] = global.texts[# 18, 0] //HP
		global.powers[# pow, 5] = pr.max_hp_start / (global.level_qtt * 1.75)
		global.powers[# pow, 7] = pr.max_hp_start

		var pow = 3
		global.powers[# pow, 4] = global.texts[# 19, 0] //Speed
		global.powers[# pow, 5] = pr.spd_start / (global.level_qtt * 3.75)
		global.powers[# pow, 7] = pr.spd_start

		var pow = 4
		global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
		global.powers[# pow, 5] = pr.assistant_shot_damage_start / global.level_qtt
		global.powers[# pow, 7] = pr.assistant_shot_damage_start

		var pow = 5
		global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
		global.powers[# pow, 5] = pr.explosive_virus_damage_start / global.level_qtt
		global.powers[# pow, 7] = pr.explosive_virus_damage_start

		var pow = 6
		global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
		global.powers[# pow, 5] = pr.flesh_bomb_damage_start / global.level_qtt
		global.powers[# pow, 7] = pr.flesh_bomb_damage_start

		var pow = 7
		global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
		global.powers[# pow, 5] = pr.gas_damage_start / global.level_qtt
		global.powers[# pow, 7] = pr.gas_damage_start

		//Timeline
		tl_div = 60
		run_duration_start = 9 * 60
		run_duration = 9 * 60
		timeline_index = tl_run
		timeline_running = true
		timeline_position = tp

		//Spawning
		spawning = false
		spawn_objects_qtt = 8
		global.spawn_objects = ds_grid_create(spawn_objects_qtt, 3)
		/*
			Object name
			Spawn chance
			Spawn type
		*/

		for (var i = 0; i < spawn_objects_qtt; i ++)
		{
			global.spawn_objects[# i, 1] = 0
			global.spawn_objects[# i, 2] = 0
		}
		
		global.spawn_objects[# 0, 0] = obj_small_spaceship

		global.spawn_objects[# 1, 0] = obj_resistant_spaceship
		
		global.spawn_objects[# 2, 0] = obj_space_mine
		
		global.spawn_objects[# 3, 0] = obj_small_asteroid
		global.spawn_objects[# 3, 2] = 1
		
		global.spawn_objects[# 4, 0] = obj_fast_spaceship
		global.spawn_objects[# 4, 2] = 1
		
		global.spawn_objects[# 5, 0] = obj_turret
		global.spawn_objects[# 5, 2] = 2
		
		global.spawn_objects[# 6, 0] = obj_bomb_spaceship
		
		global.spawn_objects[# 7, 0] = obj_laser_launcher
		global.spawn_objects[# 7, 2] = 2

		instance_create_layer(room_width / 2, room_height / 2, layer, obj_camera)
		global.shake_time = 0
		global.shake_power = 0
		
		if (global.next_tutorial != 2 && global.next_tutorial != 3) global.next_tutorial = 0
		break
	#endregion
}