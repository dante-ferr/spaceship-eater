// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information

function draw_with_chance(chances){
	randomize()
	var chance = random(100)
	var ch = 0
	
	for (var i = 0; i < array_length(chances); i ++)
	{
		ch += chances[i]
		if (chance < ch)
		{     
			return i
			break
		}
	}
	return noone
}