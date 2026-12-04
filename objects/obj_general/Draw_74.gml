/// @description Insert description here
// You can write your code in this editor

if (instance_exists(obj_transition) = false)
{
	var cam_x = camera_get_view_x(view_camera[0]) * global.gui_draw_mult
	var cam_y = camera_get_view_y(view_camera[0]) * global.gui_draw_mult
	var gui_w = view_get_wport(0)
	var gui_h = view_get_hport(0)
	
	switch(room)
	{
		#region Title Room
		case rm_title:
		
			break
		#endregion
		
		#region Credits Room
		case rm_credits:
			var fnt = fnt_main_title
			var fnt_size = font_get_size(fnt)
			var string_sep = fnt_size * 2
			
			var xx = room_width / 2 * global.gui_draw_mult
			var yy_start = cam_y + 100
			
			draw_set_halign(fa_middle)
			draw_set_font(fnt_main_title)
			draw_text(xx, yy_start, global.texts[# 34, 0])
			draw_text(xx, yy_start + string_sep, global.texts[# 35, 0])
			draw_text(xx, yy_start + string_sep * 2, "https://opengameart.org/content/railjet-long-seamless-loop")
			draw_text(xx, yy_start + string_sep * 3, "https://opengameart.org/content/space-boss-battle-theme")
			draw_text(xx, yy_start + string_sep * 4, "https://opengameart.org/content/idiots-in-space")
			draw_set_font(fnt_main)
			draw_set_halign(fa_left)
			break
		#endregion
	
		#region Run Room
		case rm_run:
			var gui_w = view_get_wport(0)

			var icon_scale = global.gui_draw_mult * .5
			var pow_icon_size = sprite_get_width(spr_powers) * icon_scale
			var sep = 30
			var xx = gui_w - sep
			var yy = sep + pow_icon_size
			for (var i = 0; i < global.powers_qtt; i ++)
			{
				if (global.powers[# i, 3] = true)
				{
					draw_sprite_ext(spr_powers, i, xx, yy, icon_scale, icon_scale, 0, c_white, 1)
					draw_sprite_ext(spr_powers_levels, global.powers[# i, 2] - 1, xx - (pow_icon_size / 2), yy - (pow_icon_size / 2), icon_scale, icon_scale, 0, c_white, 1)
					yy += pow_icon_size + 5
				}
			}

			var scale = global.gui_draw_mult * .5
			var spr_h = sprite_get_height(spr_crystal) * scale
			var sep = 15
			draw_set_valign(fa_center)
			draw_set_font(fnt_main_title)
			draw_set_color(make_color_rgb(171, 174, 190))
			draw_sprite_ext(spr_crystal, 0, sep, sep, scale, scale, 0, c_white, 1)
			draw_text(sep + spr_h + 2, sep, global.crystals)

			draw_set_valign(fa_top)
			draw_set_font(fnt_main)
		
			var col = make_color_rgb(81, 136, 34)
			var hp = 100 * global.khilor_spaceship_hp / global.khilor_spaceship_max_hp
			draw_healthbar(gui_w / 5 * 2, sep, xx - sep * 4, sep * 2, hp, c_black, col, col, 0, true, true)
		
			var col = make_color_rgb(228, 92, 95)
			var hp = 100 * obj_parasite.hp / obj_parasite.max_hp
			draw_healthbar(gui_w / 5 * 2, sep * 2.5, xx - sep * 6, sep * 4, hp, c_black, col, col, 0, true, true)

			draw_set_color(c_white)

			var attack_icons = [0, 1, 6]

			var icon_scale = global.gui_draw_mult / 1.4
			var pow_icon_size = sprite_get_width(spr_powers) * icon_scale
			var sep = 10
			var icon_sep = pow_icon_size + 7
			var xx = gui_w - sep - pow_icon_size
			var yy = gui_h / 6 * 5

			for (var i = 0; i < 3; i ++)
			{
				var scale
				if (global.current_attack = i) scale = icon_scale * 1.4
				else scale = icon_scale
	
				var p = attack_icons[i]
				var pow
				if (global.powers[# p, 3] = true)
				{
					pow = attack_icons[i]
				}
				else
				{
					pow = 8
				}
				draw_sprite_ext(spr_powers, pow, xx, yy + icon_sep * i, scale, scale, 0, c_white, 1)
			}
		
			var tutorial_part_used = global.tutorial[# global.next_tutorial, 1]
			if (global.next_tutorial = noone)
			{
				global.showing_tutorial = false
				tutorial_scale = lerp(tutorial_scale, 0, .2)
			}
			else if (tutorial_part_used = false)
			{
				global.showing_tutorial = true
				global.general_vspd = 0
				tutorial_scale = lerp(tutorial_scale, 1, .2)
			}
			if (tutorial_scale > .1)
			{
				var sep = 30
				var kp_spr = spr_khilor_portrait
				var kp_w = sprite_get_width(kp_spr) * global.gui_draw_mult
				var chat_w = sprite_get_width(spr_chat) * global.gui_draw_mult
				var chat_h = sprite_get_height(spr_chat) * global.gui_draw_mult
			
				var xx = cam_x + sep
				var yy = cam_y + gui_h - chat_h - 140
				draw_sprite_ext(kp_spr, 0, xx, yy, global.gui_draw_mult * tutorial_scale, global.gui_draw_mult * tutorial_scale, 0, c_white, 1)
			
				var chat_sep = 30
				var chat_x = xx + kp_w + chat_sep
				var chat_y = yy
				draw_sprite_ext(spr_chat, 0, chat_x, chat_y, global.gui_draw_mult * tutorial_scale, global.gui_draw_mult * tutorial_scale, 0, c_white, 1)
			
				if (tutorial_part_used = false)
				{
					var fnt = fnt_main_title
					var fnt_size = font_get_size(fnt)
					var string_sep = fnt_size * 2
					var tuto_text = global.tutorial[# global.next_tutorial, 0]
					var tuto_text_size = string_length(tuto_text)
					var chat_characters = floor(((chat_w - chat_sep) / fnt_size) * ((chat_h - chat_sep) / fnt_size))
					var tuto_text_parts = ceil(tuto_text_size / chat_characters)
					var tuto_text_characters = chat_characters / tuto_text_parts
				
					//show_message(tuto_text)
					draw_set_font(fnt)
					draw_set_color(make_color_rgb(98, 104, 113))
					draw_text_ext(chat_x + chat_sep, chat_y + chat_sep, string_copy(tuto_text, tuto_text_characters * tutorial_text_part, tuto_text_characters),
					string_sep, chat_w - chat_sep * 2)
					draw_set_halign(fa_right)
					draw_text(chat_x + chat_w - chat_sep, chat_y + chat_h + 2, global.texts[# 31, 0])
					draw_set_halign(fa_left)
					draw_set_color(c_white)
					draw_set_font(fnt_main)
				
					if (keyboard_check_pressed(vk_escape))
					{
						if (tutorial_text_part < tuto_text_parts) tutorial_text_part ++
						if (tutorial_text_part >= tuto_text_parts)
						{
							tutorial_text_part = 0
							global.tutorial[# global.next_tutorial, 1] = true
							global.next_tutorial = noone
							global.general_vspd = global.general_vspd_start
						}
					}
				}
			}
		
			break
		#endregion
	}
}