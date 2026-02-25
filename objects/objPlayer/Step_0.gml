input();





if(ww.state != State.play){ return; }

var reg = .01;
mp = clamp(mp + reg, 0, mpMax);

drawCD = clamp(drawCD - 1, 0, drawCD);

if(drawCD < 1 && instance_number(objClickCard) < 7){
	drawCD = drawCDMax;
	instance_create_depth(room_width - 32, 624, -201, objClickCard);
}



charSetPlace();
if(!inPlace){
	charShiftToPlace();
	return;
}



if(waitTime > 0){ waitTime --; return; }

if(xIn != 0 xor yIn != 0){
	
	var xt = xSpot + xIn;
	var yt = ySpot + yIn;
	
	if(charCanEnter(xt, yt)){
		charMoveTo(xt, yt);
	} else if (charMobAt(xt, yt) != noone){
		if (charMobAt(xt, yt).aly != aly){
			
			melee(charMobAt(xt, yt));
			
			
		}
	}
	
	
}