// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function damage_to_parasite(damage){
	var paras = obj_parasite
	if (paras.timer_immune <= 0)
	{
		if (position_meeting(x, y, paras) || position_meeting(x, y, obj_parasite_body_piece))
		{
			paras.hp -= damage
			paras.timer_immune = paras.timer_immune_max
			
			global.shake_time = 6
			global.shake_power = 3.5
			
			if (pers_after_attack = false) instance_destroy()
		}
	}
}