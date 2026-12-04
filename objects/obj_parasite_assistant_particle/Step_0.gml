/// @description Insert description here
// You can write your code in this editor

image_angle += angle_dir
image_alpha -= .05

image_xscale -= .03
image_yscale -= .03

if (image_alpha <= 0 || image_xscale <= 0) instance_destroy()

y += global.general_vspd