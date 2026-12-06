image_index = place_p;
if(!place_p){
    var _place_x = place_meeting(x+1,y,obj_player) || place_meeting(x-1,y,obj_player);
    var _place_y = place_meeting(x,y+1,obj_player) || place_meeting(x,y-1,obj_player);
    
    if(_place_x || _place_y) obj_player.state = "dead";
}