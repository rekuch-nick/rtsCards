

function charCanEnter(a, b){
	if(!inBounds(a, b)){ return false; }
	
	if(ww.mmap[a, b] != noone){
		if(bumpAly){
			if(aly != ww.mmap[a, b].aly){
				return false;
			}
		} else {
			return false;
		}
	}
	
	if(!passWall && ww.bmap[a, b] != noone){
		return false;
	}
	
	return true;
}


function charMoveTo(a, b){
	
	xTemp = xSpot;
	yTemp = ySpot;
	var swapWith = ww.mmap[a, b];
	
	if(swapWith != noone){
		swapWith.xSpot = xTemp;
		swapWith.ySpot = yTemp;
		ww.mmap[xTemp, yTemp] = swapWith;
	} else {
		ww.mmap[xTemp, yTemp] = noone;
	}
	
	xSpot = a;
	ySpot = b;
	ww.mmap[a, b] = id;
	
	
}

function charSetPlace(){
	xPlace = xSpot * ww.xPix;
	yPlace = ySpot * ww.yPix;
	inPlace = x == xPlace && y == yPlace;
}

function charShiftToPlace(){
	if(x < xPlace){ x = clamp(x + 8, x, xPlace); }
	if(x > xPlace){ x = clamp(x - 8, xPlace, x); }
	if(y < yPlace){ y = clamp(y + 12, y, yPlace); }
	if(y > yPlace){ y = clamp(y - 12, yPlace, y); }
}

function charInMeleeWith(){
	var foes = [];
	for(var a=xSpot-1; a<=xSpot+1; a++){ for(var b=ySpot-1; b<=ySpot+1; b++){
		if(!inBounds(a, b)){ continue; }
		if(a == xSpot && b == ySpot){ continue; }
		if(ww.mmap[a, b] != noone){
			if(ww.mmap[a, b].aly != aly){
				foes[array_length(foes)] = ww.mmap[a, b];
			}
		}
	}}
	
	if(array_length(foes) == 0){ return noone; }
	return foes[irandom_range(0, array_length(foes) - 1)];
}

function charBumpTowardsChar(c){
	if(c.xSpot > xSpot){ x += 16; }
	if(c.xSpot < xSpot){ x -= 16; }
	if(c.ySpot > ySpot){ y += 24; }
	if(c.ySpot < ySpot){ y -= 24; }
}

function charMobAt(a, b){
	if(!inBounds(a, b)){ return noone; }
	return ww.mmap[a, b];
}