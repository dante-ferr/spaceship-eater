/// @description Insert description here
// You can write your code in this editor

if (global.show_powers_menu = true)
{
	pm_width = lerp(pm_width, pm_width_goal, .2)
	pm_height = lerp(pm_height, pm_height_goal, .2)
	pm_x = view_w / 2
	pm_y = lerp(pm_y, pm_y_goal, .2)
	
	var x1 = pm_x - pm_width / 2
	var y1 = pm_y
	var x2 = pm_x + pm_width / 2
	var y2 = pm_y + pm_height
	var color = make_color_rgb(115, 115, 127)
	draw_rectangle_color(x1, y1, x2, y2, color, color, color, color, false)
}

if (resume_play_cond)
{
	var text_color = make_color_rgb(45, 49, 54)
	draw_set_color(text_color)
	draw_set_font(fnt_main_title)
	draw_text(pm_x, pm_y + pm_height - bottom_space, global.texts[# 23, 0])
	draw_set_font(fnt_main)
	draw_set_color(c_white)
}