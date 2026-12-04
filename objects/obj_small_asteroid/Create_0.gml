/// @description Insert description here
// You can write your code in this editor

event_inherited()

auto_angle = false

hspd = sign(room_width / 2 - x) * random_range(.5, 1.5)
vspd = sign(room_height / 2 - y) * random_range(.5, 1.5)

angle_spd = random_range(-4, 4)

can_be_eaten = false

pers_after_attack = false

damage = 25

hp = 70

value = 0