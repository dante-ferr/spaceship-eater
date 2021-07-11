/// @description Insert description here
// You can write your code in this editor

powers_sep = dna_b.powers_sep
room_border_sep = dna_b.room_border_sep
powers_sep = dna_b.powers_sep
room_border_sep = dna_b.room_border_sep
description_board_height = dna_b.pm_height_goal - dna_b.bottom_space

var spr = sprite_index
var spr_w = sprite_get_width(spr)
var spr_h = sprite_get_height(spr)
	
var text_w = powers_sep * 1.3 * global.gui_draw_mult
var text_scale = 1

var text_x = x * global.gui_draw_mult
var text_y = y * global.gui_draw_mult
var text_sep = font_get_size(fnt_main) + 4
var title_text_sep = font_get_size(fnt_main_title) + 3
var improve_color = make_color_rgb(255, 250, 171)
//var t_alpha = 1

var my_level = global.powers[# image_index, 2]
var my_improvement = my_level * global.powers[# image_index, 5]
var my_impro_price = global.powers[# image_index, 6]
//var my_choice_price = global.dna_price
var i_am_available = ds_list_find_index(global.available_powers, image_index) != -1
var i_am_being_used = global.powers[# image_index, 3]
var power_text = global.powers[# image_index, 4]

var mouse_rele = mouse_check_button_released(mb_left)
		
var small_text_y = text_y + (spr_h * global.gui_draw_mult) / 2

draw_set_halign(fa_middle)
draw_set_color(global.text_color)
if (description_icon = true)
{
	draw_set_alpha(text_alpha)
	
	var board_c = make_color_rgb(171, 174, 190)
	var board_out_c = make_color_rgb(45, 49, 54)
	var bo_w = 5
	var x1 = text_x - (powers_sep / 2) * global.gui_draw_mult
	var y1 = room_border_sep * global.gui_draw_mult
	var x2 = text_x + (powers_sep / 2) * global.gui_draw_mult
	var y2 = (room_border_sep + description_board_height) * global.gui_draw_mult
	
	if (i_am_being_used = true)
	{
		draw_rectangle_color(x1, y1, x2, y2, board_c, board_c, board_c, board_c, 0) //Board
	}
	if ((global.crystals > my_impro_price && my_level < global.level_qtt + 1 && i_am_being_used = true) || //I can be improved and I'm being used
	(global.first_dna_box = true && image_index = 0) || //I'm the first power
	(global.stars > global.dna_price && i_am_available = true)) //I can be bought with stars
	{
		draw_line_width_color(x1 + bo_w, y1 + bo_w, x2 - bo_w, y1 + bo_w, bo_w, improve_color, improve_color)
		draw_line_width_color(x2 - bo_w, y1 + bo_w, x2 - bo_w, y2 - bo_w, bo_w, improve_color, improve_color)
		draw_line_width_color(x2 - bo_w, y2 - bo_w, x1 + bo_w, y2 - bo_w, bo_w, improve_color, improve_color)
		draw_line_width_color(x1 + bo_w, y2 - bo_w, x1 + bo_w, y1 + bo_w, bo_w, improve_color, improve_color)
	}
	
	draw_line_width_color(x1, y1, x2, y1, bo_w, board_out_c, board_out_c)
	draw_line_width_color(x2, y1, x2, y2, bo_w, board_out_c, board_out_c)
	draw_line_width_color(x2, y2, x1, y2, bo_w, board_out_c, board_out_c)
	draw_line_width_color(x1, y2, x1, y1, bo_w, board_out_c, board_out_c)
	
	//Power information
	var name_y = small_text_y + text_sep + 4
	draw_set_font(fnt_main_title)
	draw_text_ext_transformed(text_x, name_y, global.powers[# image_index, 0], text_sep, text_w, text_scale, text_scale, 0) //Power name
	draw_set_font(fnt_main)
	draw_text_ext_transformed(text_x, name_y + title_text_sep * 3, string(my_improvement) + " " + power_text, text_sep, text_w, text_scale, text_scale, 0) //Power strongness
	draw_text_ext_transformed(text_x, name_y + title_text_sep * 5 + text_sep * 3, global.powers[# image_index, 1], text_sep, powers_sep, text_scale, text_scale, 0) //Power description
		
	//Improvement information
	if (my_level < global.level_qtt + 1)
	{
		var improvement_y = name_y + 340
		draw_set_color(improve_color)
		var improve = global.powers[# image_index, 5]
			
		draw_text_ext_transformed(text_x, improvement_y, global.texts[# 22, 0] + //Improve for
		"+" + string(improve) + " " + power_text, text_sep, text_w * .75, text_scale, text_scale, 0) //+20 of hp, for exemple
	}
	draw_set_alpha(1)
}
else
{
	if (i_am_available = false) disappear = true
}

if (disappear = true)
{
	var amount = .2
	image_xscale = lerp(image_xscale, 0, amount)
	image_yscale = lerp(image_yscale, 0, amount)
	
	if (image_xscale < .1)
	{
		instance_destroy()
	}
}
else if (global.show_powers_menu = true)
{
	image_xscale = lerp(image_xscale, 1, .2)
	image_yscale = lerp(image_yscale, 1, .2)

	if (mouse_x > x && mouse_x < x + spr_w && mouse_y > y && mouse_y < y + spr_h)
	{
		if (i_am_being_used = true && my_level < global.level_qtt + 1) ///Being used
		{
			//Drawing costs
			var xx = room_border_sep * global.gui_draw_mult + 4
			var yy = (room_border_sep + description_board_height) * global.gui_draw_mult + 10
						
			draw_set_font(fnt_main_title)
			draw_set_halign(fa_left)
			draw_text(xx, yy,  global.texts[# 24, 0] + string(my_impro_price))
			draw_set_halign(fa_middle)
			draw_set_font(fnt_main)
						
			draw_sprite_ext(spr_crystal, 0, xx + 170, yy + 10, 2, 2, 0, c_white, 1)
			
			if (global.crystals > my_impro_price)
			{
				//IMPROVE text
				draw_set_color(improve_color)
				draw_text_ext_transformed(text_x, small_text_y, global.texts[# 21, 0], text_sep, text_w, text_scale * .75, text_scale * .75, 0)
				draw_set_color(global.text_color)
				
				if (mouse_rele = true)
				{
					image_xscale = .75
					image_yscale = .75
					
					global.powers[# image_index, 2] ++
					
					global.crystals -= my_impro_price
					global.powers[# image_index, 6] += global.power_price_growing
					
					audio_play_sound(snd_click, 10, false)
				}
			}
		}
		else //Not being used
		{
			if (i_am_available = true) //There is available powers
			{
				//Drawing costs
				if (global.first_dna_box = false)
				{
					var xx = room_border_sep * global.gui_draw_mult + 4
					var yy = (room_border_sep + description_board_height) * global.gui_draw_mult + 10
						
					draw_set_font(fnt_main_title)
					draw_set_halign(fa_left)
					draw_text(xx, yy, global.texts[# 24, 0] + string(global.dna_price))
					draw_set_halign(fa_middle)
					draw_set_font(fnt_main)
						
					draw_sprite_ext(spr_star, 0, xx + 170, yy + 10, 2, 2, 0, c_white, 1)
				}
				
				if (global.stars > global.dna_price || global.first_dna_box = true) //Can be chosen
				{
					//CHOOSE text
					draw_set_color(improve_color)
					draw_text_ext_transformed(text_x, small_text_y, global.texts[# 20, 0], text_sep, text_w, text_scale * .75, text_scale * .75, 0)
					draw_set_color(global.text_color)
					
					if (mouse_rele)
					{
						image_xscale = .75
						image_yscale = .75
						
						ds_list_clear(global.available_powers)
						
						global.powers[# image_index, 3] = true //Being used
						if (global.first_dna_box = false)
						{
							global.stars -= global.dna_price
							global.dna_price += global.dna_price_growing
						}	
						global.first_dna_box = false
						
						audio_play_sound(snd_click, 10, false)
					}
				}
			}
		}
	}
}
else disappear = true

draw_sprite_ext(sprite_index, image_index, global.gui_draw_mult * x, global.gui_draw_mult * y, global.gui_draw_mult * image_xscale, global.gui_draw_mult * image_yscale, image_angle, image_blend, image_alpha)
if (description_icon = true)
{
	draw_sprite_ext(spr_powers_levels, my_level - 1, (x - spr_w / 2) * global.gui_draw_mult, (y - spr_h / 2) * global.gui_draw_mult, global.gui_draw_mult * image_xscale, global.gui_draw_mult * image_yscale, image_angle, image_blend, image_alpha)
}

draw_set_color(c_white)
draw_set_halign(fa_left)
text_alpha = image_xscale