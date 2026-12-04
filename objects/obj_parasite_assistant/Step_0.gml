/// @description Insert description here
// You can write your code in this editor

var cam_x = camera_get_view_x(view_camera[0])
var cam_y = camera_get_view_y(view_camera[0])
var cam_w = camera_get_view_width(view_camera[0])
var cam_h = camera_get_view_height(view_camera[0])

var paras = obj_parasite
var shot_damage = paras.assistant_shot_damage
var near_enemy = instance_nearest(x, y, obj_enemy_dad)
if (instance_exists(near_enemy) && (near_enemy.x > cam_x + cam_w || near_enemy.x < cam_x ||
near_enemy.y > cam_y + cam_h || near_enemy.y < cam_y))
{
	near_enemy = noone
}

around_paras_angle += apa_speed
var paras_dist = 25
x = paras.x + lengthdir_x(paras_dist, around_paras_angle)
y = paras.y + lengthdir_y(paras_dist, around_paras_angle)

if (timer_attack > 0) timer_attack --
if (instance_exists(near_enemy))
{
	if (timer_attack <= 0)
	{
		timer_attack = timer_attack_max
		var shot = instance_create_depth(x, y, depth + global.shot_depth, obj_parasite_assistant_shot)
		shot.goal_x = near_enemy.x
		shot.goal_y = near_enemy.y
		shot.damage = shot_damage
		shot.spd = shot_spd
	}

	angle = point_direction(x, y, near_enemy.x, near_enemy.y)
}
else
{
	angle = paras.angle
}

image_angle += angle_difference(angle, image_angle) * .2