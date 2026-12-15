event_inherited();
if(keyboard_check_pressed(vk_escape)) game_end();

switch (state) {
    case "froz":
        hspd = 0;
        move_dir = 0;
        move_spd = 0;
         var _stop   = keyboard_check_pressed(vk_space);
        if(_stop){ 
            state = "move";
            vspd = 0;
            vspd = jump_height;
        }
        if(alarm[0] <= 0) alarm[0] = time;
    break

    case "move":
        var _jump   = place_meeting(x,y+1,obj_collision);
        var _right  = keyboard_check(ord("D"));
        var _left   = keyboard_check(ord("A"));
        var _up     = keyboard_check_pressed(ord("W"));
        var _stop   = keyboard_check_pressed(vk_space);
        var _move = (_right - _left) != 0;
        var _move_h = (_right - _left);
        if(_stop){ 
            state = "froz";
            vspd = 0;
            vspd = jump_height;
        }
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
        
        if(_move_h > 0){
            obj_muga.get_side = true;
            set_side = true;
        } else if(_move_h < 0){
            obj_muga.get_side = false;
            set_side = false;
        }
        hspd = lengthdir_x(move_spd,move_dir);
        alarm[0] = -1;
        
        
        if(instance_place(x,y,obj_spiky)) state = "dead";
        var _c = instance_place(x,y+1,obj_cracked_block);
        if(_c) _c.state = state;
    break;
    
	case "walk":
        var _ground = place_meeting(x+sign(hspd),y,obj_collision);
        var _key   = keyboard_check_pressed(vk_space);
        if(_key){ 
            state = "froz";
            vspd = jump_height;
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
        if(alarm[1] <= 0) alarm[1] = 60;
    break;
}