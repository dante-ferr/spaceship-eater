/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (explosion_type != noone)
{
	instance_create_depth(x, y, depth + global.explosion_depth, explosion_type)
}