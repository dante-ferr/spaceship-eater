/// @description Insert description here
// You can write your code in this editor

draw_self()

var spr = sprite_index
var spr_w = sprite_get_width(spr)
var spr_h = sprite_get_height(spr)

var text_x = x + spr_w / 2
var text_sep = 5
var blocks_sep = text_sep * 2

draw_set_halign(fa_middle)
if (mouse_x > x && mouse_x < x + spr_w && mouse_y > y && mouse_y < y + spr_h)
{
	var mouse_rele = mouse_check_button_released(mb_left)
	
	if (global.powers[# image_index, 3] = true) ///Being used
	{
		if (global.stars < global.dna_price)
		{
			draw_set_color(c_lime)
			draw_text(x + spr_w / 2, y + spr_h + 1, global.texts[# 21, 0]) //IMPROVE text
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
		draw_text(x + spr_w / 2, y + spr_h + 1, global.texts[# 20, 0]) //CHOOSE text
		draw_set_color(c_white)
		
		if (mouse_rele)
		{
			global.powers[# image_index, 3] = true
		}
	}
	
	if (show_description = true)
	{
		//Power information
		var name_y = y + spr_h + text_sep + 4
		draw_text(x, name_y, global.powers[# image_index, 0]) //Power name
		draw_text_ext(x, name_y + text_sep + 1, global.powers[# image_index, 1], 5, powers_sep) //Power description
		
		//Improvement information
		var improvement_y = name_y + 100
		draw_set_color(c_lime)
		for (var i = 0; i < 2; i ++)
		{
			var improvement = global.power_upgrade_improvement[# image_index, i]
			var text = global.power_upgrade_improvement[# image_index, i + 2]
			if (improvement != noone)
			{
				var xx = x + spr_w / 2
				var yy = improvement_y
				draw_text(xx, yy, global.texts[# 20, 0])
			}
		}
		draw_set_color(c_white)
	}
}

draw_set_halign(fa_left)