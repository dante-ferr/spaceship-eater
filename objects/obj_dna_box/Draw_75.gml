/// @description Insert description here
// You can write your code in this editor

if (global.show_powers_menu = true && ds_list_size(global.available_powers) = 0)
{
	var text_color = make_color_rgb(45, 49, 54)
	draw_set_color(text_color)
	draw_set_font(fnt_main_title)
	draw_text(pm_x * global.gui_draw_mult, (pm_y + pm_height - bottom_space) * global.gui_draw_mult + 10, global.texts[# 23, 0])
	draw_set_font(fnt_main)
	draw_set_color(c_white)
}