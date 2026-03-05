if(ww.state != State.play){ return; }




if(firstFrame){
	firstFrame = false;
	xt = xSpot; yt = ySpot;
	
	if(moveType == "right"){
		xt = ww.W + 1;
	}
	
	var x1 = xx;
	var y1 = yy;
	var x2 = xt * ww.xPix + (ww.xPix / 2);
	var y2 = yt * ww.yPix + (ww.yPix / 2);
	
	
	var angle = arctan2(y2 - y1, x2 - x1);
	xSpeed = cos(angle) * moveSpeed;
	ySpeed = sin(angle) * moveSpeed;
	
	return;
}



xx += xSpeed;
yy += ySpeed;

xSpot = floor(xx / ww.xPix);
ySpot = floor(yy / ww.yPix);

x = xSpot * ww.xPix;
y = ySpot * ww.yPix;


if(!inBounds(xSpot, ySpot)){
	instance_destroy();
	return;
}


if(ww.mmap[xSpot, ySpot] != noone){
	if(ww.mmap[xSpot, ySpot].aly != aly){
		ww.mmap[xSpot, ySpot].hp -= pow;
		instance_destroy(); return;
	}
}






