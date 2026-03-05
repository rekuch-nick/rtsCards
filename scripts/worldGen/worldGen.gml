function worldGen(){ with(objWorld){
	
	with(objTile){ instance_destroy(); }
	
	for(var a=0; a<41; a++){
		for(var b=0; b<11; b++){
			fmap[a, b] = noone;
			bmap[a, b] = noone;
			pmap[a, b] = noone;
			mmap[a, b] = noone;
		}
	}
	
	for(var a=0; a<41; a++){ for(var b=0; b<11; b++){
		fmap[a, b] = choose(imgTileDirt, imgTileGrass);
		
		//if(roll(2)){ bmap[a, b] = imgTileRock; }
	}}

	
	mmap[pc.xSpot, pc.ySpot] = pc;
	
	
	//mmap[39, 2] = objMob; mmap[38, 3] = objMob; mmap[39, 4] = objMob;
	//mmap[40, irandom_range(0, 10)] = objMobPortal;
	
	
	for(var a=0; a<41; a++){ for(var b=0; b<11; b++){
		if(fmap[a, b] != noone){
			var s = instance_create_depth(a * ww.xPix, b * ww.yPix, ww.layerFloor, objTile);
			s.sprite_index = fmap[a, b];
			fmap[a, b] = s;
		}
		
		if(bmap[a, b] != noone){
			var s = instance_create_depth(a * ww.xPix, b * ww.yPix, ww.layerBlock, objTile);
			s.sprite_index = bmap[a, b];
			bmap[a, b] = s;
		}
		
		if(mmap[a, b] != noone && mmap[a, b] != pc){
			var s = instance_create_depth(a * ww.xPix, b * ww.yPix, ww.layerMob, mmap[a, b]);
			if(mmap[a, b] == objMobPortal){ ww.portal = s; }
			mmap[a, b] = s;
			
			
		}
		
	}}
	
	
}}