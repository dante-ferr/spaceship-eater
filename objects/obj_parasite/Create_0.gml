/// @description Insert description here
// You can write your code in this editor

event_inherited()

sep_right = 0
sep_left = 0
sep_top = 0
sep_bottom = 0

set_stats = true

spd_start = 0
max_hp_start = 0
eat_time_start = 0
eat_damage_start = 0
shot_damage_start = 0
assistant_shot_damage_start = 0
explosive_virus_damage_start = 0
flesh_bomb_damage_start = 0
gas_damage_start = 0

/*
function set_stats_again() {
	ini_open("savedata.ini")
	spd = ini_read_real("stats", "spd", spd_start)
	max_hp = ini_read_real("stats", "max_hp", max_hp_start)
	eat_time = ini_read_real("stats", "eat_time", eat_time_start)
	eat_damage = ini_read_real("stats", "eat_damage", eat_damage_start)
	shot_damage = ini_read_real("stats", "shot_damage", shot_damage_start)
	assistant_shot_damage = ini_read_real("stats", "assistant_shot_damage", assistant_shot_damage_start)
	explosive_virus_damage = ini_read_real("stats", "explosive_virus_damage", explosive_virus_damage_start)
	flesh_bomb_damage = ini_read_real("stats", "flesh_bomb_damage", flesh_bomb_damage_start)
	gas_damage = ini_read_real("stats", "gas_damage", gas_damage_start)
	ini_close()
}*/

global.min_turret_y = 20

explosive_virus_alpha = .4
explosive_virus_scale = 1.5

shot_spd = 4

angle = 0
collision = true

room_limit_collision = true
defeated = false

global.current_attack = 0

eat_time_max = 20
eat_time = eat_time_max

timer_tentacle_attack_max = 90
timer_tentacle_attack = timer_tentacle_attack_max

tentacle_attack = false
eating_target = false
tentacle_goal_x = 0
tentacle_goal_y = 0
tentacle_spd = 13
tentacle_return_spd = -5
target_enemy = noone

create_assistant = true

timer_create_gas_max = 29
timer_create_gas = timer_create_gas_max

timer_shot_max = 40
timer_shot = timer_shot_max

timer_immune_max = 50
timer_immune = 0

immune_dis = true
timer_immune_dis_max = 7
timer_immune_dis = 0

pers_after_attack = true

create_defeated_explosion = true

var body_pieces_number = 6
for (var i = 0; i < body_pieces_number; i ++)
{
	var start_angle = 70
	var end_angle = -70
	var angle_dif = 360 - angle_difference(start_angle, end_angle)
	
	var piece_angle_sep = angle_dif / (body_pieces_number - 1)
	var meat_piece = instance_create_depth(x, y, depth + 1, obj_parasite_body_piece)
	meat_piece.start_angle = start_angle + piece_angle_sep * i
}
