/// @description Insert description here
// You can write your code in this editor

image_xscale -= .005
image_yscale -= .005

image_alpha -= .02

if (image_alpha <= 0 || image_xscale <= 0) instance_destroy()

x += hspd
y += vspd

y += global.general_vspd