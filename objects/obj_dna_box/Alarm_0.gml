/// @description Insert description here
// You can write your code in this editor

var powers_sep = (room_width - room_border_sep * 2) / global.powers_qtt
		
var xx = room_border_sep + pb_id * powers_sep
var yy = room_border_sep
var pb = instance_create_layer(xx, yy, "Dna_box", obj_powers_button)
pb.image_index = pb_id
pb.powers_sep = powers_sep

if (pb_id < global.powers_qtt)
{
	pb_id ++
	alarm[0] = alarm_0_time
}