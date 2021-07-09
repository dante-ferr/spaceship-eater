/// @description Insert description here
// You can write your code in this editor

if (global.show_powers_menu = true)
{
	draw_set_font(fnt_main_title)
	draw_set_halign(fa_middle)
	draw_text(pm_x * global.text_mult, (pm_y + pm_height / 2) * global.text_mult, global.texts[# 23, 0])
	draw_set_font(fnt_main)
	draw_set_halign(fa_middle)
}