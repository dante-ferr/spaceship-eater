/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (auto_angle = true) image_angle = point_direction(x, y, x + hspd, y + vspd)

if (following_parasite_vspd = false)
{
	y += global.general_vspd
}

if (x > room_width + 100 || x < -100 || y > room_height + 200 || y < -100) instance_destroy()

if (hp <= 0)
{
	instance_destroy()
	
	global.stars += drop
	global.crystals += drop
}