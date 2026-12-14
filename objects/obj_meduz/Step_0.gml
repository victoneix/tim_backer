// Inherit the parent event
event_inherited();

switch (state) {
    case "idle":
        hspd = 0;
    break;
    
    case "free":
        hspd = move_dir * move_spd;
        if(place_meeting(x+hspd,y,obj_collision)){
            move_dir *=-1;
        }
        
        if(place_meeting(x+32*(move_dir),y,obj_collision)){
            alarm[0] = 0;
        } else {
        	if(alarm[0] < 0) alarm[0] = 60;
        }
    break;
	
}
show_debug_message(alarm[0]);