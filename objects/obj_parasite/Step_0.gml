/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (set_stats = true)
{
	set_stats = false
	
	set_stats_again()
	hp = max_hp
}

var right = keyboard_check(ord("D"))
var left = keyboard_check(ord("A"))
var top = keyboard_check(ord("W"))
var bottom = keyboard_check(ord("S"))

var h_spd = (right - left) * spd
var v_spd = (bottom - top) * spd

if (v_spd < 0) v_spd += global.general_vspd

hspd = lerp(hspd, h_spd, .1)
vspd = lerp(vspd, v_spd, .1)

angle += angle_difference(point_direction(x, y, mouse_x, mouse_y), angle) * .2

//if (instance_exists(wall_collision)) push_obj(2, 5, point_direction(x, y, wall_collision.x, wall_collision.y) + 180)