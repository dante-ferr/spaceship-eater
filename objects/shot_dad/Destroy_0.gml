/// @description Insert description here
// You can write your code in this editor

event_inherited()

sprite_sep(sprite_index)

if (explosion_type != noone && (x > -sep_left && x < room_width + sep_right && y > -sep_top && y < room_height + sep_bottom))
{
	instance_create_depth(x, y, depth + global.explosion_depth, explosion_type)
}