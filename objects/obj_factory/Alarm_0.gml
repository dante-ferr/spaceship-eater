/// @description Insert description here
// You can write your code in this editor

var xx = random_range(x - sprite_width / 2, x + sprite_width / 2)
var yy = random_range(y - sprite_height / 2, y + sprite_height / 2)
instance_create_depth(xx, yy, depth + global.explosion_depth, obj_death_explosion)

global.shake_power += .25
alarm[0] = 10