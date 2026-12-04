/// @description Insert description here
// You can write your code in this editor

event_inherited()

var gun = instance_create_depth(x, y, depth - 1, obj_turret_gun)
gun.turret = self

if (being_eaten = true)
{
	gun.timer_shot = gun.timer_shot_max
}

hp = 150

timer_attack_max = 135
timer_attack = timer_attack_max

value = 35