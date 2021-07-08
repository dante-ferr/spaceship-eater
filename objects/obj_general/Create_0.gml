/// @description Insert description here
// You can write your code in this editor

global.general_vspd_start = -.75//-.35
global.general_vspd = global.general_vspd_start

global.current_zone = "Spaceships"

next_grid_max = 16
global.next_grid = 0

creating_wall = [false, false]

global.wall_size = 16
walls_surf = surface_create(room_width, ceil((room_height * 1.5) / global.wall_size) * global.wall_size)
current_wall = noone
global.wall_max_height = 0
global.wall_height = 0
wall_count = [0, 0]
set_wall_height = [true, true]
global.wall_height = [0, 0]
global.wall_creation_y = room_height + global.wall_size * 3

global.explosion_depth = -2
global.shot_depth = -4
global.particle_depth = -6

bg_obj_frames = [0, 0]

//Coins and dna
global.first_dna_box = true
global.dna_price_start = 100
global.dna_price = global.dna_price_start

global.crystals = 0
global.stars = 0

//Texts
global.language = 0
/*
	0 -> Português
*/
global.texts = ds_grid_create(20, 1)

global.texts[# 0, 0] = "Devorar"
global.texts[# 1, 0] = "Se agarra a um inimigo para consumi-lo."
global.texts[# 2, 0] = "Disparo"
global.texts[# 3, 0] = "Consome um pouco de hp para disparar um pedaço de carne."
global.texts[# 4, 0] = "Casca Grossa"
global.texts[# 5, 0] = "Aumenta os pontos de vida."
global.texts[# 6, 0] = "Pressa"
global.texts[# 7, 0] = "Aumenta a velocidade."
global.texts[# 8, 0] = "Ajudante"
global.texts[# 9, 0] = "Cria um pequeno ajudante que atira em inimigos."
global.texts[# 10, 0] = "Vírus Explosivo"
global.texts[# 11, 0] = "Explode inimigos destruídos."
global.texts[# 12, 0] = "Bomba de Carne"
global.texts[# 13, 0] = "Causa dano em área."
global.texts[# 14, 0] = "Gás venenoso"
global.texts[# 15, 0] = "Libera um gás que danifica naves."
global.texts[# 16, 0] = "de velocidade para consumir."
global.texts[# 17, 0] = "de dano."
global.texts[# 18, 0] = "de saúde."
global.texts[# 19, 0] = "de velocidade."
global.texts[# 20, 0] = "ESCOLHER"
global.texts[# 21, 0] = "APRIMORAR"
//global.texts[# 16, 0] = 
//global.texts[# 17, 0] = 

x = y / 60

//Powers
global.powers_qtt = 8
global.level_qtt = 5

global.powers = ds_grid_create(powers_qtt, 4)
/*
	Name
	Description
	Level
	Being Used
*/

global.power_upgrade_improvement = ds_grid_create(powers_qtt, 4)
/*
	Improvement 0
	Improvement 1
	Improvement 0 text
	Imrpovement 1 text
*/


for (var i = 0; i < powers_qtt; i ++)
{
	ini_open("savedata.ini")
	global.powers[# i, 2] = ini_read_real("player", "power" + string(i), 0)
	ini_close()
	
	global.powers[# i, 3] = false
	
	global.power_upgrade_improvement[# i, 1] = noone
	global.power_upgrade_improvement[# i, 3] = noone
}

for (var i = 0; i < powers_qtt; i ++)
{
	global.powers[# i, 0] = global.texts[# i * 2, global.language]
	global.powers[# i, 1] = global.texts[# i * 2 + 1, global.language]
}

var pr = instance_create_layer(room_width / 2, 40, "pr", obj_parasite)
pr.spd_start = 1
pr.max_hp_start = 100
pr.eat_time_start = 40
pr.eat_damage_start = 22
pr.shot_damage_start = 50
pr.assistant_shot_damage_start = 25
pr.explosive_virus_damage_start = 17
pr.flesh_bomb_damage_start = 75
pr.gas_damage_start = 10

var pow = 0
global.power_upgrade_improvement[# pow, 0] = -pr.eat_time_start / (global.level_qtt / 2)
global.power_upgrade_improvement[# pow, 1] = pr.eat_damage_start / (global.level_qtt / 2)
global.power_upgrade_improvement[# pow, 2] = global.texts[# 16, 0] //Speed to eat
global.power_upgrade_improvement[# pow, 3] = global.texts[# 17, 0] //Damage

var pow = 1
global.power_upgrade_improvement[# pow, 0] = pr.shot_damage_start / global.level_qtt
global.power_upgrade_improvement[# pow, 2] = global.texts[# 17, 0] //Damage

var pow = 2
global.power_upgrade_improvement[# pow, 0] = pr.max_hp_start / global.level_qtt
global.power_upgrade_improvement[# pow, 2] = global.texts[# 18, 0] //HP

var pow = 3
global.power_upgrade_improvement[# pow, 0] = pr.spd_start / global.level_qtt
global.power_upgrade_improvement[# pow, 2] = global.texts[# 19, 0] //Speed

var pow = 4
global.power_upgrade_improvement[# pow, 0] = pr.assistant_shot_damage_start / (global.level_qtt / 1.3)
global.power_upgrade_improvement[# pow, 2] = global.texts[# 17, 0] //Damage

var pow = 5
global.power_upgrade_improvement[# pow, 0] = pr.explosive_virus_damage_start / global.level_qtt
global.power_upgrade_improvement[# pow, 2] = global.texts[# 17, 0] //Damage

var pow = 6
global.power_upgrade_improvement[# pow, 0] = pr.flesh_bomb_damage_start / global.level_qtt
global.power_upgrade_improvement[# pow, 2] = global.texts[# 17, 0] //Damage

var pow = 7
global.power_upgrade_improvement[# pow, 0] = pr.gas_damage_start / global.level_qtt
global.power_upgrade_improvement[# pow, 2] = global.texts[# 17, 0] //Damage

/*
function eat_power() {
	with (obj_parasite)
	{
		eat_time += global.power_upgrade_improvement[# 0, 2]
		eat_damage += global.power_upgrade_improvement[# 0, 3]
	}
	global.powers[# 0, 3] = true
}

function shot_power() {
	with (obj_parasite)
	{
		shot_damage += global.power_upgrade_improvement[# 1, 2]
	}
	
	global.powers[# 1, 3] = true
}

function body_shield_power() {
	with (obj_parasite)
	{
		max_hp += global.power_upgrade_improvement[# 2, 2]
	}
	global.powers[# 2, 3] = true
}

function hustle_power() {
	with (obj_parasite)
	{
		spd_start += global.power_upgrade_improvement[# 3, 2]
	}
	global.powers[# 3, 3] = true
}

function assistant_power() {
	with (obj_parasite)
	{
		assistant_shot_damage += global.power_upgrade_improvement[# 4, 2]
	}
	
	global.powers[# 4, 3] = true
}

function explosive_virus_power() {
	with (obj_parasite)
	{
		explosive_virus_damage += global.power_upgrade_improvement[# 5, 2]
	}
	global.powers[# 5, 3] = true
}

function flesh_bomb_power() {
	with (obj_parasite)
	{
		flesh_bomb_damage += global.power_upgrade_improvement[# 6, 2]
	}
	global.powers[# 6, 3] = true
}

function acid_power() {
	with (obj_parasite)
	{
		gas_damage += global.power_upgrade_improvement[# 7, 2]
	}
	global.powers[# 7, 3] = true
}