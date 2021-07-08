/// @description Insert description here
// You can write your code in this editor

event_inherited()

spd_start = 1
spd = spd_start

max_hp_start = 100
max_hp = max_hp_start
hp = max_hp

eat_time_start = 40
eat_time = eat_time_start
eat_damage_start = 22
eat_damage = eat_damage_start

shot_damage_start = 50
shot_damage = shot_damage_start

assistant_shot_damage_start = 25
assistant_shot_damage = assistant_shot_damage_start

explosive_virus_damage_start = 17
explosive_virus_damage = explosive_virus_damage_start

flesh_bomb_damage_start = 75
flesh_bomb_damage = flesh_bomb_damage_start

gas_damage_start = 50
gas_damage = gas_damage_start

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
