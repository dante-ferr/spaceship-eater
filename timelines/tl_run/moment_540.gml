instance_create_layer(room_width / 2, room_height + 50, "Boss", obj_factory)
obj_general.spawning = true
audio_stop_sound(global.game_music)
audio_play_sound(snd_boss, 5, true)

global.spawn_objects[# 0, 1] = .75
global.spawn_objects[# 1, 1] = .6	
global.spawn_objects[# 2, 1] = 0	
global.spawn_objects[# 3, 1] = 0
global.spawn_objects[# 3, 1] = 0	
global.spawn_objects[# 4, 1] = 0
global.spawn_objects[# 4, 1] = 0	
global.spawn_objects[# 5, 1] = 0	
global.spawn_objects[# 6, 1] = 0	
global.spawn_objects[# 7, 1] = 0