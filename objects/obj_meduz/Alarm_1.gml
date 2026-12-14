var _ball = instance_create_layer(x,y-8,layer,obj_ball);
_ball.speed = sign(move_dir);
_ball.direction = sign(move_dir);
state = "free";
alarm[0] = choose(60,120,180,240);