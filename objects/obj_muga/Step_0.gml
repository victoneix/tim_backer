// Inherit the parent event
event_inherited();

switch (state) {
    case "idle":
        hspd = 0;
    break;
    
    case "free":
        var _dir = point_direction(x,y,obj_player.x,obj_player.y);
        hspd = lengthdir_x(move_spd,_dir);
    break;
}

if(obj_player.x > x){
    get_side = true;
} else {
    get_side = false;
}

if(get_side){
    if(obj_player.set_side){
        state = "free";
    } else {
        state = "idle";
    }
} else {
    if(obj_player.set_side){
        state = "idle";
    } else {
        state = "free";
    }
}

show_debug_message(state);
show_debug_message(hspd);