/// @description Insert description here
// You can write your code in this editor

var xx = random_range(x - sprite_width / 2, x + sprite_width / 2)
var yy = random_range(y - sprite_height / 2, y + sprite_height / 2)
instance_create_depth(xx, yy, depth + global.particle_depth, obj_parasite_assistant_particle)
alarm[0] = time_spawn_particle