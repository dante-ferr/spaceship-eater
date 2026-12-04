/// @description Insert description here
// You can write your code in this editor

turrets = [1, 1, 1]
var center_sep = 13

for (var i = 0; i < 2; i ++)
{
	var xx = -68 + i * 136
	var yy = -center_sep
	var turret = instance_create_depth(x + xx, y + yy, depth - 1, obj_factory_turret)
	turret.turret_id = i
	turret.const_x = xx
	turret.const_y = yy
}
var xx = 0
var yy = -center_sep
var turret = instance_create_depth(x + xx, y + yy, depth - 1, obj_factory_big_turret)
turret.turret_id = 2
turret.const_x = xx
turret.const_y = yy

create_explosions = true