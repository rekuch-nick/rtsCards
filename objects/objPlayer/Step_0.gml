input();





if(ww.state != State.play){ return; }

var reg = .01;
mp = clamp(mp + reg, 0, mpMax);

//drawCD = clamp(drawCD - 1, 0, drawCD);
//if(drawCD < 1 && instance_number(objClickCard) < 7){
//	drawCD = drawCDMax;
//	instance_create_depth(room_width - 32, 624, -201, objClickCard);
//}




if(shotCD > 0){
	shotCD --;
} else {
	var spl = spell(autoShots[autoShotIndex]);
	shotCD = spl.cdMax;
	xt = clamp(xSpot + 1, 0, ww.W);
	yt = ySpot;
	instance_create_depth(xt * ww.xPix, yt * ww.yPix, ww.layerEff, spl.obj);
}

if(commonSummonCD > 0){
	commonSummonCD --;
} else {
	var spl = spell(commonSummon[commonSummonIndex]);
	commonSummonCD = 30;
	//var cords = getMoblessSpaceAround(xSpot, ySpot);
	var cords = getMoblessSpaceOnLeft();
	if(cords != noone){
		commonSummonCD = spl.cdMax;
		xt = cords.a;
		yt = cords.b;
		instance_create_depth(xt * ww.xPix, yt * ww.yPix, ww.layerMob, spl.obj);
	}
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




