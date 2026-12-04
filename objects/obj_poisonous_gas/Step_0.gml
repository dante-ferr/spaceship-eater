/// @description Insert description here
// You can write your code in this editor

event_inherited()

y += global.general_vspd

image_angle += angle_spd

if (image_index >= image_number - 1)
{
	image_speed = 0
	image_alpha -= .0075
}
else
{
	image_alpha = .5
	image_speed = 1.5
}

if (image_alpha <= 0) instance_destroy()

if (timer_damage > 0) timer_damage --
else if (image_alpha > .15)
{
	timer_damage = timer_damage_max
	damage_to_enemy(obj_parasite.gas_damage, false)
}