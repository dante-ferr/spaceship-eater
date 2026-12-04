/// @description Insert description here
// You can write your code in this editor

going_to_goal = false

cam_x = camera_get_view_x(view_camera[0])// * global.gui_draw_mult
cam_y = camera_get_view_y(view_camera[0])// * global.gui_draw_mult

var cam_w = camera_get_view_width(view_camera[0])
var cam_h = camera_get_view_height(view_camera[0])
//show_message(cam_x)
view_w = view_get_wport(0)
view_h = view_get_hport(0)

goal_x = room_width / 2
goal_y = cam_y + cam_h / 5 * 4

global.show_powers_menu = false

room_border_sep = 8
//powers_menu_surf = surface_create(room_width, room_height / 2)

bottom_space = 10 * global.gui_draw_mult

pm_width_goal = view_w - room_border_sep * 2 * global.gui_draw_mult
pm_width = 0
pm_height_goal = view_h / 2 + bottom_space
pm_height = 0

resume_play_cond = false

pm_x = y
pm_y_goal = cam_y + room_border_sep * global.gui_draw_mult
pm_y = y

pb_id = 0

set_alarm_0 = true
alarm_0_time = 7

powers_sep = (cam_w - room_border_sep * 2) / global.powers_qtt
randomize()
if (global.first_dna_box = false)
{
	var pow = ds_list_create()
	for (var i = 0; i < global.powers_qtt; i ++)
	{
		if (global.powers[# i, 3] = false) ds_list_add(pow, i)
	}
	
	for (var i = 0; i < global.dna_box_power_qtt; i ++)
	{
		var list_size = ds_list_size(pow)
		var pw = ds_list_find_value(pow, irandom(list_size - 1))
		
		ds_list_add(global.available_powers, pw)
		ds_list_delete(pow, ds_list_find_index(pow, pw))
	}
	ds_list_destroy(pow)
}
else
{
	ds_list_add(global.available_powers, 0)
}