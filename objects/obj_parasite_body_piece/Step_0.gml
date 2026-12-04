/// @description Insert description here
// You can write your code in this editor

event_inherited()

var parasite_sep = sprite_get_width(spr_parasite_head) / 2 - 4
var const_x = obj_parasite.x + lengthdir_x(parasite_sep, start_angle + obj_parasite.angle)
var const_y = obj_parasite.y + lengthdir_y(parasite_sep, start_angle + obj_parasite.angle)

x = clamp(lerp(x, const_x, const_pos_amount), obj_parasite.x - parasite_sep, obj_parasite.x + parasite_sep)
y = clamp(lerp(y, const_y, const_pos_amount), obj_parasite.y - parasite_sep, obj_parasite.y + parasite_sep)

scale_max = .9
var min_scale = .4
var scale = obj_parasite.hp * (scale_max - min_scale) / obj_parasite.max_hp
image_xscale = min_scale + scale
image_yscale = min_scale + scale

image_angle = start_angle + obj_parasite.angle

image_index = index	

image_alpha = obj_parasite.image_alpha

flash_alpha = obj_parasite.flash_alpha