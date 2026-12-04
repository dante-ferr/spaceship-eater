/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (create_laser = true)
{
	create_laser = false
	
	var xx = x + 22 * image_xscale
	var laser = instance_create_depth(xx, y + 8, depth + global.shot_depth, obj_laser)
	laser.image_xscale = room_width * image_xscale
	laser.l_launcher = self
}