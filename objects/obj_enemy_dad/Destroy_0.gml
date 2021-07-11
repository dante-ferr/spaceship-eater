/// @description Insert description here
// You can write your code in this editor

sprite_sep(sprite_index)

if (x > -sep_left && x < room_width + sep_right && y > -sep_top && y < room_height + sep_bottom)
{
	audio_play_sound(snd_explosion, 10, false)
	instance_create_depth(x, y, depth + global.explosion_depth, obj_death_explosion)
	global.shake_time = 7
	global.shake_power = 4
}