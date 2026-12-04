
switch (state) {
    case "froz":
        hspd = 0;
        vspd = 0;
        if(alarm[0] <= 0) alarm[0] = time;
    break

    case "ctrl":
        var _jump   = place_meeting(x,y+1,obj_collision);
        var _right  = keyboard_check(ord("D"));
        var _left   = keyboard_check(ord("A"));
        var _up     = keyboard_check(ord("W"));
        hspd = (_right-_left);
        vspd += grav;
        vspd = clamp(vspd,vspd_min,vspd_max);
        if(_jump && _up){
            vspd = -4;
        }
    break;
    
	case "walk":
        var _ground = place_meeting(x+sign(hspd),y,obj_collision);
        var _stop   = keyboard_check_pressed(vk_space);
        if(_stop) state = "froz";
        hspd = move_dir * move_spd;
        vspd += grav;
        vspd = clamp(vspd,vspd_min,vspd_max);
        if(_ground){
            move_dir*=-1;
        }
    break;

}