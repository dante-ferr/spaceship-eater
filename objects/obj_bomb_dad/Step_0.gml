/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (image_xscale >= scale_average + scale_var || image_xscale <= scale_average - scale_var)
{
	scale_spd *= -1
}

image_xscale += scale_spd
image_yscale += scale_spd