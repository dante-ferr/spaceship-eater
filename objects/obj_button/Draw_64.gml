/// @description Insert description here
// You can write your code in this editor

draw_set_color(global.text_color)
draw_set_font(fnt_main_title)
draw_set_halign(fa_middle)
draw_set_valign(fa_center)
draw_text_transformed(x * global.gui_draw_mult, y * global.gui_draw_mult, txt, image_xscale / xscale_start, image_yscale / yscale_start, 0)
draw_set_halign(fa_left)
draw_set_valign(fa_top)
draw_set_font(fnt_main)
draw_set_color(c_white)