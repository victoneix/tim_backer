with(obj_player){
    if(state == "move"){
        vspd = approach(vspd,0.8,0);
    } else if(state == "froz"){
        vspd -= 0.24;
    }
}