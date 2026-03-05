



if(ww.state != State.play){ return; }

if(hp < 1){
	if(ww.portal == id){ ww.portal = noone; }
	
	ww.mmap[xSpot, ySpot] = noone;
	instance_destroy();
	return;
}


charSetPlace();
if(!inPlace){
	charShiftToPlace();
	return;
}


if(waitTime > 0){
	waitTime --;
	return;
}

if(canMelee){
	var m = charInMeleeWith();
	if(m != noone){
		melee(m);
		return;
	}
}



xt = xSpot;
yt = ySpot;

if(roll(wanderChance)){
	xt = xSpot + choose(-1, 0, 0, 1);
	yt = ySpot + choose(-1, 0, 0, 1);
} else {
	
	xTar = pc.xSpot;
	yTar = pc.ySpot;
	if(aly){
		//if(ww.portal != noone){ xTar = ww.portal.xSpot; yTar = ww.portal.ySpot; }
		xTar = irandom_range(ww.W - 5, ww.W - 1);
		yTar = irandom_range(0, ww.H - 1);
	}
	
	if(!aly){
		if(ai == AI.simple){
			if(xTar > xSpot){ xt ++; }
			if(xTar < xSpot){ xt --; }
			if(yTar > ySpot){ yt ++; }
			if(yTar < ySpot){ yt --; }
		}
		
		if(ai == AI.vert){
			if(ySpot <= 0){ yDir = 1; }
			if(ySpot >= 10){ yDir = -1; }
			
			yt += yDir;
		}
	}
	
	
	
	if(aly){
		
		if(ai == AI.simple){
			if(roll(75)){
				if(xTar > xSpot){ xt ++; }
				if(xTar < xSpot){ xt --; }
			} else {
				if(yTar > ySpot){ yt ++; }
				if(yTar < ySpot){ yt --; }
			}
		}
		
	}
}

if(charCanEnter(xt, yt)){
	charMoveTo(xt, yt);
	waitTime = waitTimeMax;
}
