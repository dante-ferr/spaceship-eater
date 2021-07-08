/// @description Insert description here
// You can write your code in this editor

event_inherited()
if (global.show_powers_menu = true)
{
	var pm_x = room_width / 2
	pm_y = lerp(pm_y, room_border_sep, .2)
	pm_width = lerp(pm_width, room_width - room_border_sep * 2, .2)
	pm_height = lerp(pm_height, room_height / 2 - room_border_sep * 2, .2)
	
	var x1 = pm_x - pm_width / 2
	var y1 = pm_y - pm_height / 2
	var x2 = pm_x + pm_width / 2
	var y2 = pm_y + pm_height / 2
	var color = make_color_rgb(132, 135, 149)
	draw_rectangle_color(x1, y1, x2, y2, color, color, color, color, false)
}