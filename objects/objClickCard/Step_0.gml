
if(ww.state != State.play){ return; }








if(x > 0){
	x -= 2;
	
	while(collision_point(x, y, objClickCard, true, true) || x < 0){
		x ++;
	}
	
	depth = -201 - x;
}


if(pc.lClick && pc.mp >= cost){
	if(mouse_x >= x && mouse_x < x + sprite_width){
		if(mouse_y >= y && mouse_y < y + sprite_height){
			
			if(cardExecute(card)){
				pc.mp -= cost;
				instance_destroy();
			}
			
		}
	}
}

if(pc.rClick ){
	if(mouse_x >= x && mouse_x < x + sprite_width){
		if(mouse_y >= y && mouse_y < y + sprite_height){
			instance_destroy();
		}
	}
}

