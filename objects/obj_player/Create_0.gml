event_inherited();
time = game_get_speed(gamespeed_fps)*6;

jump_height = -3.6;
move_spd_max = 2;
set_side = 0;

acc = .2;
dcc = .2;
state = "move";

approach = function(val1 = 0, val2 = 0, amount = 0){
	if(val1 < val2){
		val1 += amount
		if(val1 > val2)
			return val2;
	} else{
		val1 -= amount
		if(val1 < val2)
			return val2;
	}
	return val1;
}