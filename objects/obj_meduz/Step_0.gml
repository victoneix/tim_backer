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
    break;
	
}
