function getMoblessSpaceAround(xx, yy){
	
	for(var r = 1; r < 4; r ++){
		
		var a = xx + irandom_range(-r, r);
		var b = yy + irandom_range(-r, r);
		
		var thresh = (1 + r + r) * (1 + r + r);
		for(var i=0; i<thresh; i++){
			
			var ok = true;
			if(!inBounds(a, b)){ ok = false; }
			if(ok && ww.mmap[a, b] != noone){ ok = false; }
			if(ok && ww.bmap[a, b] != noone){ ok = false; }
			if(ok){
				return {a: a, b: b};
			}
			
			a ++;
			if(a > xx + r){
				a = xx - r;
				b ++;
				if(b > yy + r){
					b = yy - r;
				}
			}
			
		}
		
		
	}
	
	return noone;
	
}




function getMoblessSpaceOnLeft(){
	var bb = irandom_range(0, ww.H - 1);
	for(var i=0; i<ww.H; i++){
		if(ww.mmap[0, bb] == noone){
			if(ww.bmap[0, bb] == noone){
				return {a:0, b:bb};
			}
		}
	}
	return noone;
}