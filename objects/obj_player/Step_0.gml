
switch (state) {
    case "idle":
        hspd = 0;
        vspd = 0;
        if(alarm[0] <= 0) alarm = 60;
    break
    
	case "walk":
        var _ground = place_meeting(x+sign(hspd),y,obj_collision);
        var _stop   = keyboard_check_pressed(ord("E"));
        if(_stop) state = "idle";
        hspd = move_dir * move_spd;
        vspd += grav;
        vspd = clamp(vspd,vspd_min,vspd_max);
        if(_ground){
            move_dir*= -1;
        }
    break;
}