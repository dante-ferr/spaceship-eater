/// @description Insert description here
// You can write your code in this editor

var explo = instance_create_depth(x, y, depth + global.explosion_depth, obj_enemy_bomb_explosion)
explo.damage = 30
explo.image_xscale = .9
explo.image_yscale = .9