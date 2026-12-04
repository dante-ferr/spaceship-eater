/// @description Insert description here
// You can write your code in this editor

global.next_tutorial = 2
var transition = instance_create_layer(0, 0, "Transition", obj_transition)
transition.dest = "restart"
transition.timer_disappear = 70