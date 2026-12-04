/// @description Insert description here
// You can write your code in this editor

event_inherited()

if (timer_flying > 0) timer_flying --
if (timer_flying <= 0)
{
	instance_destroy()
}