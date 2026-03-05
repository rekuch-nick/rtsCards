function getStr(c){
	return c.str;
}

function getDex(c){
	return c.dex;
}



function spawnMob(){
	var b = irandom_range(0, ww.H - 1);
	if(ww.mmap[ww.W - 1, b] == noone){
		if(ww.bmap[ww.W - 1, b] == noone){
			ww.mmap[ww.W - 1, b] = instance_create_depth((ww.W - 1) * ww.xPix, b * ww.yPix, ww.layerMob, objMob);
			return true;
		}
	}
	
	return false;
}