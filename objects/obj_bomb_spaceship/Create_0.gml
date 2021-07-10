/// @description Insert description here
// You can write your code in this editor

event_inherited()

v_spd = global.general_vspd + .1
h_spd = sign(room_width / 2 - x) * .6

timer_attack_max = 120
timer_attack = timer_attack_max

shot_spd = 2.75

hp = 200

bomb_spd = 1