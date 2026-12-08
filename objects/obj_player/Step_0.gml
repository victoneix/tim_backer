
if(keyboard_check_pressed(vk_escape)) game_end();
    
vspd += grav;
vspd = clamp(vspd,vspd_min,vspd_max);

switch (state) {
    case "froz":
        hspd = 0;
        move_dir = 0;
        move_spd = 0;
        //vspd = 0;
        if(alarm[0] <= 0) alarm[0] = time;
    break

    case "move":
        var _jump   = place_meeting(x,y+1,obj_collision);
        var _right  = keyboard_check(ord("D"));
        var _left   = keyboard_check(ord("A"));
        var _up     = keyboard_check(ord("W"));
        var _stop   = keyboard_check_pressed(vk_space);
        var _move = (_right - _left) != 0;
        if(_stop){ 
            state = "froz";
            vspd = 0;
            vspd = jump_height;
        }
        vspd += grav;
        vspd = clamp(vspd,vspd_min,vspd_max);
        if(_move){
            move_dir = point_direction(0,0,(_right-_left),0);
            move_spd = approach(move_spd,move_spd_max,acc); 
        } else {
        	move_spd = approach(move_spd,0,dcc); 
        }
        if(_jump && _up){
            vspd = 0;
            vspd = jump_height;
        }
        hspd = lengthdir_x(move_spd,move_dir);
        if(place_meeting(x,y,obj_spiky)) state = "dead";
    break;
    
	case "walk":
        var _ground = place_meeting(x+sign(hspd),y,obj_collision);
        var _key   = keyboard_check_pressed(vk_space);
        if(_key){ 
            state = "froz";
            vspd = -4;
        }
        if(hspd != 0){
            hspd = approach(move_spd,move_spd_max,acc); 
        } else {
        	hspd = approach(move_spd,0,dcc); 
        }
        hspd = move_dir * move_spd_max;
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