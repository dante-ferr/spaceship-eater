/// @description Insert description here
// You can write your code in this editor

event_inherited()

var xx = x + 22 * image_xscale
var laser = instance_create_depth(xx, y + 8, depth + global.shot_depth, obj_laser)
laser.image_xscale = room_width * image_xscale
laser.l_launcher = self

particle_timer = 8
alarm[0] = particle_timer

can_be_eaten = false

hp = 200

laser_sound = audio_play_sound(snd_laser, 10, true)

damage_to_kss = 55