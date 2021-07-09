/// @description Insert description here
// You can write your code in this editor

var xx = room_border_sep + powers_sep / 2 + pb_id * powers_sep
var yy = room_border_sep * 2.75
var pb = instance_create_layer(xx, yy, "Dna_box_1", obj_powers_button)
pb.image_index = pb_id
pb.dna_b = self
pb.show_description = true

pb_id ++
if (pb_id < global.powers_qtt)
{
	alarm[0] = alarm_0_time
}