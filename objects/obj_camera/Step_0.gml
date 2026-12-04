/// @description Insert description here
// You can write your code in this editor

if (global.shake_time > 0)
{
	global.shake_time --
	x = random_range(xstart - global.shake_power, xstart + global.shake_power)
	y = random_range(ystart - global.shake_power, ystart + global.shake_power)
}
else
{
	x = xstart 
	y = ystart
}