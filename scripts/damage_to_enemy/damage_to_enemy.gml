// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function damage_to_enemy(damage, enemy_immunity){
	var enemy = instance_place(x, y, obj_enemy_dad)
	//if (enemy != noone) show_message(ds_list_find_index(enemy.immune_list, self))
	if (enemy != noone && ds_list_find_index(enemy.immune_list, self) = -1)
	{
		enemy.hp -= damage
		enemy.flash_alpha = 1
		if (enemy_immunity = true)
		{
			ds_list_add(enemy.immune_list, self)
		}
		
		global.shake_time = 5
		global.shake_power = 2.5
		
		if (enemy.hp <= 0)
		{
			global.crystals += enemy.value
			
			if (global.powers[# 5, 3] = true)
			{
				var paras = obj_parasite
				var explo = instance_create_depth(enemy.x, enemy.y, enemy.depth + global.explosion_depth, obj_parasite_bomb_explosion)
				explo.damage = paras.explosive_virus_damage
				explo.image_alpha = paras.explosive_virus_alpha
				explo.image_xscale = paras.explosive_virus_scale
				explo.image_yscale = paras.explosive_virus_scale
			}
		}
		
		if (pers_after_attack = false) instance_destroy()
	}
}