// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function reset_power_prices() {
	for (var i = 0; i < global.powers_qtt; i ++)
	{
		global.powers[# i, 6] = global.power_start_price
		for (var j = 0; j < global.powers[# i, 2]; j ++)
		{
			global.powers[# i, 6] *= global.power_price_growing
			//show_message("")
		}
	}
}