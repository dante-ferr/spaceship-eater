/// @description Insert description here
// You can write your code in this editor

if (timer_disappear > 0) timer_disappear --

if (appearing = true)
{
	image_alpha += alpha_grow
	if (image_alpha >= 1)
	{
		if (dest = "restart")
		{
			room_restart()
			
			ini_open("savedata.ini")
			for (var i = 0; i < global.powers_qtt; i ++)
			{
				ini_write_real("powers", "power_" + string(i) + "_level", global.powers[# i, 2])
				//ini_write_real("powers", "power_" + string(i) + "_price", global.powers[# i, 6])
			}
			ini_write_real("coins", "crystals", global.crystals)
			for (var i = 0; i < global.tutorial_texts_qtt; i ++)
			{
				ini_write_real("tutorial", "tutorial_text_" + string(i), global.tutorial[# i, 1])
			}
			
			ini_close()
		}
		else room_goto(dest)
		appearing = false
	}
}
else if (timer_disappear <= 0)
{
	image_alpha -= alpha_grow
	
	if (image_alpha <= 0)
	{
		persistent = false
		instance_destroy()
	}
}