/// @description Insert description here
// You can write your code in this editor

var average_yscale = 1
var yscale_var = .1

if (image_yscale < average_yscale - yscale_var || image_yscale > average_yscale + yscale_var)
{
	scale_spd = -scale_spd
}

image_yscale += scale_spd

if (!instance_exists(l_launcher)) instance_destroy()

damage_to_parasite(damage)

y += global.general_vspd