/// @description Insert description here
// You can write your code in this editor

event_inherited()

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

function set_stats_again() {
	ini_open("savedata.ini")
	spd = ini_read_real("player", "spd", spd_start)
	max_hp = ini_read_real("player", "max_hp", max_hp_start)
	eat_time = ini_read_real("player", "eat_time", eat_time_start)
	eat_damage = ini_read_real("player", "eat_damage", eat_damage_start)
	shot_damage = ini_read_real("player", "shot_damage", shot_damage_start)
	assistant_shot_damage = ini_read_real("player", "assistant_shot_damage", assistant_shot_damage_start)
	explosive_virus_damage = ini_read_real("player", "explosive_virus_damage", explosive_virus_damage_start)
	flesh_bomb_damage = ini_read_real("player", "flesh_bomb_damage", flesh_bomb_damage_start)
	gas_damage = ini_read_real("player", "gas_damage", gas_damage_start)
	ini_close()
}

angle = 0
collision = true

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
