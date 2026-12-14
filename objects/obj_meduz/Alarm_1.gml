var _ball = instance_create_layer(x,y-8,layer,obj_ball);
_ball.speed = sign(move_dir) * 2;
_ball.direction = 90*(move_dir*0);
alarm[0] = choose(120,180,240);
alarm[2] = 30;