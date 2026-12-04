/// @description Insert description here
// You can write your code in this editor

//Flash
draw_self()
if (flash_alpha > 0)
{
	flash_alpha -= .1
	
	shader_set(shd_flash)
	
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale,
	image_angle, flash_color, flash_alpha)
	
	shader_reset()
}