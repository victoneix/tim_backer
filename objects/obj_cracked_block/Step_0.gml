if(!place && place_meeting(x,y-1,obj_player)){
    place = true;
}
if(place && !place_meeting(x,y-1,obj_player)){
    instance_destroy();
}

show_debug_message(place);