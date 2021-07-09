/// @description Insert description here
// You can write your code in this editor

powers_sep = dna_b.powers_sep
room_border_sep = dna_b.room_border_sep
powers_sep = dna_b.powers_sep
room_border_sep = dna_b.room_border_sep
description_board_height = dna_b.pm_height_goal

var spr = sprite_index
var spr_w = sprite_get_width(spr)
var spr_h = sprite_get_height(spr)
	
var text_w = powers_sep * 1.2 * global.text_mult
var text_scale = 1

var text_x = x * global.text_mult
var text_y = y * global.text_mult
var text_sep = font_get_size(fnt_main) + 3
var title_text_sep = font_get_size(fnt_main_title) + 3
var text_color = make_color_rgb(45, 49, 54)
var t_alpha = 1

var my_level = global.powers[# image_index, 2]
var my_improvement = my_level * global.powers[# image_index, 5]
var power_text = global.powers[# image_index, 4]

var mouse_rele = mouse_check_button_released(mb_left)
		
var small_text_y = text_y + (spr_h * global.text_mult) / 2

draw_set_halign(fa_middle)
if (show_description = true)
{
	draw_set_alpha(text_alpha)
	draw_set_color(text_color)
	
	var board_c = make_color_rgb(171, 174, 190)
	var board_out_c = make_color_rgb(45, 49, 54)
	var bo_w = 3
	var x1 = text_x - (powers_sep / 2) * global.text_mult
	var y1 = room_border_sep * global.text_mult
	var x2 = text_x + (powers_sep / 2) * global.text_mult
	var y2 = (room_border_sep + description_board_height) * global.text_mult
	if (global.powers[# image_index, 3] = false || global.stars > global.dna_price)
	{
		draw_rectangle_color(x1, y1, x2, y2, board_c, board_c, board_c, board_c, 0) //Board
	}
	draw_line_width_color(x1, y1, x2, y1, bo_w, board_out_c, board_out_c)
	draw_line_width_color(x2, y1, x2, y2, bo_w, board_out_c, board_out_c)
	draw_line_width_color(x2, y2, x1, y2, bo_w, board_out_c, board_out_c)
	draw_line_width_color(x1, y2, x1, y1, bo_w, board_out_c, board_out_c)
	
	draw_sprite(spr_powers_levels, my_level, x - spr_w / 2, y - spr_h / 2)
	
	//Power information
	var name_y = small_text_y + text_sep + 4
	draw_set_font(fnt_main_title)
	draw_text_ext_transformed(text_x, name_y, global.powers[# image_index, 0], text_sep, text_w, text_scale, text_scale, 0) //Power name
	draw_set_font(fnt_main)
	draw_text_ext_transformed(text_x, name_y + title_text_sep * 3, "- " + string(my_improvement) + " " + power_text, text_sep, text_w, text_scale, text_scale, 0) //Power strongness
	draw_text_ext_transformed(text_x, name_y + title_text_sep * 5 + text_sep * 3, global.powers[# image_index, 1], text_sep, powers_sep, text_scale, text_scale, 0) //Power description
		
	//Improvement information
	var improvement_y = name_y + 340
	draw_set_color(c_lime)
	var improve = global.powers[# image_index, 5]
			
	draw_text_ext_transformed(text_x, improvement_y, global.texts[# 22, 0] + //Improve for
	"+" + string(improve) + " " + power_text, text_sep, text_w * .75, text_scale, text_scale, 0) //+20 of hp, for exemple
	
	draw_set_color(c_white)
	draw_set_alpha(1)
}

if (global.show_powers_menu = true)
{
	image_xscale = lerp(image_xscale, 1, .2)
	image_yscale = lerp(image_yscale, 1, .2)

	if (mouse_x > x - spr_w / 2 && mouse_x < x + spr_w / 2 && mouse_y > y - spr_h / 2 && mouse_y < y + spr_h / 2)
	{
		if (global.powers[# image_index, 3] = true) ///Being used
		{
			if (global.stars > global.dna_price)
			{
				draw_set_color(c_lime)
				draw_text_ext_transformed(text_x, small_text_y, global.texts[# 21, 0], text_sep, text_w, text_scale * .75, text_scale * .75, 0) //IMPROVE text
				draw_set_color(c_white)
			
				if (mouse_rele = true)
				{
					if (global.first_dna_box = false)
					{
						global.stars -= global.dna_price
						global.dna_price += global.dna_price_start / 5
					
						global.powers[# image_index, 2] ++
					}	
					global.first_dna_box = false
				}
			}
		}
		else //Not being used
		{
			draw_set_color(c_lime)
			draw_text_ext_transformed(text_x, small_text_y, global.texts[# 20, 0], text_sep, text_w, text_scale * .75, text_scale * .75, 0) //CHOOSE text
			draw_set_color(c_white)
		
			if (ds_list_find_index(global.available_powers, image_index) != -1 && mouse_rele)
			{
				global.powers[# image_index, 3] = true
				ds_list_clear(global.available_powers)
			}
		}
	}
}
else
{
	var amount = .2
	image_xscale = lerp(image_xscale, 0, amount)
	image_yscale = lerp(image_yscale, 0, amount)
	
	if (image_xscale < .1) instance_destroy()
}

draw_sprite_ext(sprite_index, image_index, global.text_mult * x, global.text_mult * y, global.text_mult * image_xscale, global.text_mult * image_yscale, image_angle, image_blend, image_alpha)

draw_set_halign(fa_left)
text_alpha = image_xscale