/// @description Insert description here
// You can write your code in this editor

global.next_tutorial = 3
var transition = instance_create_layer(0, 0, "Transition", obj_transition)
transition.dest = "restart"
transition.image_blend = c_white
transition.timer_disappear = 180
transition.alpha_grow = .012