/// @description Insert description here
// You can write your code in this editor

global.general_vspd_start = -.35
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
global.shot_depth = 4
global.particle_depth = -6

global.attack_stop_y = 20

bg_obj_frames = [0, 0]

//Coins and dna
global.first_dna_box = true
global.dna_price_start = 100
global.dna_price = global.dna_price_start
global.dna_price_growing = global.dna_price_start / 5

global.crystals = 300
global.stars = 0

//Texts
global.gui_draw_mult = view_get_wport(0) / camera_get_view_width(view_camera[0])
global.language = 0
/*
	0 -> Português
*/
global.texts = ds_grid_create(40, 1)

global.texts[# 0, 0] = "Tentáculos"
global.texts[# 1, 0] = "Pode ser usado para consumir inimigos e para locomoção."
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
global.texts[# 22, 0] = "Aprimore para "
global.texts[# 23, 0] = "Pressione ESC para continuar o jogo."
global.texts[# 24, 0] = "Preço: "
//global.texts[# 16, 0] = 
//global.texts[# 17, 0] = 

x = y / 60

//Powers
global.power_start_price = 100
global.power_price_growing = global.power_start_price / 5
global.dna_box_power_qtt = 2
global.powers_qtt = 8
global.level_qtt = 5

global.powers = ds_grid_create(global.powers_qtt, 7)
global.available_powers = ds_list_create()
/*
	Name
	Description
	Level
	Being Used
	Text
	Improvement
	Price
*/

for (var i = 0; i < global.powers_qtt; i ++)
{
	global.powers[# i, 0] = global.texts[# i * 2, global.language]
	global.powers[# i, 1] = global.texts[# i * 2 + 1, global.language]
	
	ini_open("savedata.ini")
	global.powers[# i, 2] = 6//ini_read_real("powers", "power" + string(i) + "level", 1)
	global.powers[# i, 3] = true//false
	global.powers[# i, 6] = ini_read_real("powers", "power" + string(i) + "price", global.power_start_price)
	ini_close()
}

global.powers[# 0, 3] = true

var pr = instance_create_layer(room_width / 2, 40, "Parasite", obj_parasite)
pr.spd_start = 1
pr.max_hp_start = 100
pr.hp = pr.max_hp_start
pr.eat_time_start = 40
pr.eat_damage_start = 22
pr.shot_damage_start = 70
pr.assistant_shot_damage_start = 30
pr.explosive_virus_damage_start = 10
pr.flesh_bomb_damage_start = 100
pr.gas_damage_start = 10

var pow = 0
global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
global.powers[# pow, 5] = pr.eat_damage_start / (global.level_qtt / 2)

var pow = 1
global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
global.powers[# pow, 5] = pr.shot_damage_start / global.level_qtt

var pow = 2
global.powers[# pow, 4] = global.texts[# 18, 0] //HP
global.powers[# pow, 5] = pr.max_hp_start / global.level_qtt

var pow = 3
global.powers[# pow, 4] = global.texts[# 19, 0] //Speed
global.powers[# pow, 5] = pr.spd_start / global.level_qtt

var pow = 4
global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
global.powers[# pow, 5] = pr.assistant_shot_damage_start / (global.level_qtt / 1.3)

var pow = 5
global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
global.powers[# pow, 5] = pr.explosive_virus_damage_start / global.level_qtt

var pow = 6
global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
global.powers[# pow, 5] = pr.flesh_bomb_damage_start / global.level_qtt

var pow = 7
global.powers[# pow, 4] = global.texts[# 17, 0] //Damage
global.powers[# pow, 5] = pr.gas_damage_start / global.level_qtt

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