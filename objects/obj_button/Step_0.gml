/// @description Insert description here
// You can write your code in this editor

var half_w = sprite_width / 2
var half_h = sprite_height / 2
var mouse_on = mouse_x > x - half_w && mouse_x < x + half_w &&
mouse_y > y - half_h && mouse_y < y + half_h
var clicking_me = mouse_on && mouse_check_button_released(mb_left)
switch(action)
{
	case "start_game":
		text = global.texts[# 25, 0]
		
		if (clicking_me = true)
		{
			room_goto(rm_run)
		}
		
		break
	
	case "reset_progress":
		text = global.texts[# 26, 0]
		
		if (clicking_me = true)
		{
			ini_open("savedata.ini")
			ini_section_delete("powers")
			ini_section_delete("coins")
			ini_close()

			game_restart()
		}
		break
}

if (mouse_on = true)
{
	xscale = xscale_start * .93
	yscale = yscale_start * .93
}
else
{
	xscale = xscale_start
	yscale = yscale_start
}
if (clicking_me = true)
{
	image_xscale = xscale_start * .8
	image_yscale = yscale_start * .8
	
	audio_play_sound(snd_click, 10, false)
}

image_xscale = lerp(image_xscale, xscale, .2)
image_yscale = lerp(image_yscale, yscale, .2)