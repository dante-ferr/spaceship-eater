/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (instance_exists(obj_factory))
{
	vspd = global.general_vspd_start
	timer_attack_max = 250
}
else
{
	timer_attack_max = 130
}
timer_attack = timer_attack_max

shot_spd = 3

hp = 200

value = 25