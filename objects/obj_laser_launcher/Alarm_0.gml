/// @description Insert description here
// You can write your code in this editor

randomize()
var part = instance_create_depth(x + 22 * image_xscale, y + 8, depth + 2, obj_blue_particle)
part.hspd = image_xscale
part.vspd = random_range(-.5, .5)

alarm[0] = particle_timer