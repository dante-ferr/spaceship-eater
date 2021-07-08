/// @description Insert description here
// You can write your code in this editor

event_inherited()
randomize()

hspd = 0
vspd = 0

auto_angle = false

var surfaces_x = ds_list_create()
for (var i = 0; i < 2; i ++)
{
	if (global.wall_height[i] > 0)
	{
		var side_xscale = !i * 2 - 1
		ds_list_add(surfaces_x, room_width * i + global.wall_height[i] * global.wall_size * side_xscale)
	}
}

var list_size = ds_list_size(surfaces_x)
if (list_size > 0)
{
	surf_x = ds_list_find_value(surfaces_x, irandom_range(0, list_size - 1))
	var tower_size = irandom_range(1, 4)
	var tower_chunk_width = sprite_get_width(spr_tower_chunk)
	var turret_xscale = sign(room_width / 2 - surf_x)
	
	var yy = global.wall_creation_y - global.next_grid
	for (var i = 0; i < tower_size; i ++)
	{
		var xx = surf_x + (i - 1) * tower_chunk_width * turret_xscale
		var tower = instance_create_layer(xx, yy, layer, obj_tower_chunk)
		tower.image_xscale = turret_xscale
	}
	
	x = surf_x + tower_chunk_width * (tower_size - 1) * turret_xscale
	y = yy
	image_xscale = turret_xscale
}

ds_list_destroy(surfaces_x)