/// @description Insert description here
// You can write your code in this editor

ini_open("savedata.ini")
ini_write_real("player", "spd", spd)
ini_write_real("player", "max_hp", max_hp)
ini_write_real("player", "eat_time", eat_time)
ini_write_real("player", "eat_damage", eat_damage)
ini_write_real("player", "shot_damage", shot_damage)
ini_write_real("player", "assistant_shot_damage", assistant_shot_damage)
ini_write_real("player", "explosive_virus_damage", explosive_virus_damage)
ini_write_real("player", "flesh_bomb_damage", flesh_bomb_damage)
ini_write_real("player", "gas_damage", gas_damage)
ini_close()