/// @description Insert description here
// You can write your code in this editor

var cam_w = camera_get_view_width(view_camera[0])
var cam_h = camera_get_view_height(view_camera[0])
var cam_x = camera_get_view_x(view_camera[0])
var cam_y = camera_get_view_y(view_camera[0])

if (y <= cam_y + cam_h)
{
	global.general_vspd = 0
}
else
{
	y += global.general_vspd
}

var existing_turrets = 0
for (var i = 0; i < 3; i ++)
{
	if (turrets[i] = true)
	{
		existing_turrets ++
	}
}

if (existing_turrets <= 0)
{
	if (create_explosions = true)
	{
		create_explosions = false
		instance_destroy(obj_enemy_dad)
		obj_general.spawning = false
		global.shake_power = 0
		global.shake_time = 1000
		
		alarm[0] = 10
		alarm[1] = 240
	}
}