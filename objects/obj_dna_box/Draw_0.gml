/// @description Insert description here
// You can write your code in this editor

event_inherited()
draw_self()

if (global.show_powers_menu = true)
{
	pm_width = lerp(pm_width, pm_width_goal, .2)
	pm_height = lerp(pm_height, pm_height_goal, .2)
	pm_x = room_width / 2
	pm_y = lerp(pm_y, pm_y_goal, .2)
	
	var x1 = pm_x - pm_width / 2
	var y1 = pm_y - pm_height / 2
	var x2 = pm_x + pm_width / 2
	var y2 = pm_y + pm_height / 2
	var color = make_color_rgb(91, 92, 105)
	draw_rectangle_color(x1, y1, x2, y2, color, color, color, color, false)
}