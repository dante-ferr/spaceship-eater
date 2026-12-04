// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function damage_to_parasite(damage){
	var paras = obj_parasite
	if (paras.timer_immune <= 0)
	{
		if (place_meeting(x, y, paras) || place_meeting(x, y, obj_parasite_body_piece))
		{
			if (damage > 0)
			{
				paras.hp -= damage
				paras.timer_immune = paras.timer_immune_max
			
				global.shake_time = 6
				global.shake_power = 3.5
			}
			
			if (pers_after_attack = false) instance_destroy()
		}
	}
}