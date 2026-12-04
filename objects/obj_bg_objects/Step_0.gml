/// @description Insert description here
// You can write your code in this editor

if (set_angle_spd = true)
{
	set_angle_spd = false
	
	if (image_index > 6) angle_spd = random_range(-.3, .3)
	else angle_spd = random_range(-.12, .12)
}
else image_angle += angle_spd

if (y < -sprite_height / 2) instance_destroy()

y += global.general_vspd * 0.4	