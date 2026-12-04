// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function sprite_sep(spr) {
	sep_right = sprite_get_width(spr) - sprite_get_xoffset(spr)
	sep_left = sprite_get_xoffset(spr)
	sep_top = sprite_get_yoffset(spr)
	sep_bottom = sprite_get_height(spr) - sprite_get_yoffset(spr)
}