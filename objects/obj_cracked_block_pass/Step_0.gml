if(!coll && place_meeting(x,y-1,obj_player)){
    coll = true;
}

if(coll && !place_meeting(x,y-1,obj_player)){
    coll = false;
    pass--;
}

if(pass <= 0) instance_destroy();
    show_debug_message(pass);