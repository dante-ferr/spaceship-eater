/// @description Insert description here
// You can write your code in this editor

var gui_w = view_get_wport(0)

var icon_scale = global.gui_draw_mult * .5
var pow_icon_size = sprite_get_width(spr_powers) * icon_scale
var sep = 30
var xx = gui_w - sep
var yy = sep + pow_icon_size
for (var i = 0; i < global.powers_qtt; i ++)
{
	if (global.powers[# i, 3] = true)
	{
		draw_sprite_ext(spr_powers, i, xx, yy, icon_scale, icon_scale, 0, c_white, 1)
		draw_sprite_ext(spr_powers_levels, global.powers[# i, 2], xx - (pow_icon_size / 2), yy - (pow_icon_size / 2), icon_scale, icon_scale, 0, c_white, 1)
		yy += pow_icon_size + 5
	}
}

var scale = global.gui_draw_mult * .5
var spr_h = sprite_get_height(spr_crystal) * scale
draw_set_valign(fa_center)
draw_set_font(fnt_main_title)
draw_set_color(make_color_rgb(171, 174, 190))
draw_sprite_ext(spr_crystal, 0, sep, sep, scale, scale, 0, c_white, 1)
draw_text(sep + spr_h + 2, sep, global.crystals)

draw_sprite_ext(spr_star, 0, sep + spr_h * 5, sep, scale, scale, 0, c_white, 1)
draw_text(sep + spr_h * 6 + 2, sep, global.stars)

draw_set_valign(fa_top)
draw_set_font(fnt_main)

var col = make_color_rgb(228, 92, 95)
var hp = 100 * obj_parasite.hp / obj_parasite.max_hp
draw_healthbar(gui_w / 5 * 2, sep, xx - sep * 3, sep * 2, hp, c_black, col, col, 0, true, true)

draw_set_color(c_white)

var attack_icons = [0, 1, 6]

var icon_scale = global.gui_draw_mult
var pow_icon_size = sprite_get_width(spr_powers) * icon_scale
var sep = 30
var icon_sep = pow_icon_size + 10
var xx = gui_w - sep - pow_icon_size
var yy = gui_w / 2

for (var i = 0; i < 3; i ++)
{
	var scale
	if (global.current_attack = i) scale = icon_scale * 1.4
	else scale = icon_scale
	
	var pow = attack_icons[i]
	if (global.powers[# pow, 3] = true)
	{
		draw_sprite_ext(spr_powers, pow, xx, yy + icon_sep * i, scale, scale, 0, c_white, 1)
	}
}