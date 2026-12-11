if(!coll && place_meeting(x,y-1,obj_player)){
    coll = true;
}
if(coll && !place_meeting(x,y-1,obj_player)){
    instance_destroy();
}