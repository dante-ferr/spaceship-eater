/// @description Insert description here
// You can write your code in this editor

var spr = sprite_index
var sep_right = sprite_get_width(spr) - sprite_get_xoffset(spr)
var sep_left = sprite_get_xoffset(spr)
var sep_top = sprite_get_yoffset(spr)
var sep_bottom = sprite_get_height(spr) - sprite_get_yoffset(spr)

if (x > -sep_left && x < room_width + sep_right && y > -sep_top && y < room_height + sep_bottom)
{
	instance_create_depth(x, y, depth + global.explosion_depth, obj_death_explosion)
}