/// @description Insert description here
// You can write your code in this editor

going_to_goal = false

goal_x = room_width / 2
goal_y = room_height / 4 * 5

global.show_powers_menu = false

room_border_sep = 32
powers_menu_surf = surface_create(room_width, room_height / 2)

pm_width = 0
pm_height = 0

pm_y = y

pb_id = 0

alarm_0_time = 10