
switch (state) {
    case "froz":
        hspd = 0;
        vspd = 0;
        if(alarm[0] <= 0) alarm[0] = time;
    break

    case "move":
        var _jump   = place_meeting(x,y+1,obj_collision);
        var _right  = keyboard_check(ord("D"));
        var _left   = keyboard_check(ord("A"));
        var _up     = keyboard_check(ord("W"));
        var _stop   = keyboard_check_pressed(vk_space);
        if(_stop) state = "walk";
        hspd = (_right-_left)*move_spd;
        vspd += grav;
        vspd = clamp(vspd,vspd_min,vspd_max);
        if(_jump && _up){
            vspd = -4;
        }
        if(place_meeting(x,y,obj_spiky)) state = "dead";
        if(instance_place(x+sign(hspd),y+sign(vspd),obj_death_block)) state = "dead";
    break;
    
	case "walk":
        var _ground = place_meeting(x+sign(hspd),y,obj_collision);
        var _key   = keyboard_check_pressed(vk_space);
        if(_key) state = "froz";
        hspd = move_dir * move_spd;
        vspd += grav;
        vspd = clamp(vspd,vspd_min,vspd_max);
        if(_ground){
            move_dir*=-1;
        }
        if(instance_place(x,y,obj_spiky)) state = "dead";
    break;

    case "dead":
        hspd = 0;
        vspd = 0;
        sprite_index = spr_player_death;
        if(alarm[1] <= 0) alarm[1] = time;
    break;

}