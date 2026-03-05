function cardExecute(card){
	
	if(card.isMana){
		pc.mp = clamp(pc.mp + card.val, 0, pc.mpMax);
		return true;
	}
	
	if(card.summon != noone){
		
		var cords = getMoblessSpaceAround(pc.xSpot, pc.ySpot);
		if(cords == noone){ return false; }
		
		ww.mmap[cords.a, cords.b] = instance_create_depth(cords.a * ww.xPix, cords.b * ww.yPix, ww.layerMob, card.summon);
		return true;
	}
	
	
	
	
	return false;
}