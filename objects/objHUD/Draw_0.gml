if(ww.state == State.play){ 

draw_rectangle_color(0, 11*48, room_width, room_height, c_navy, c_navy, c_black, c_black, false);

	
	/*
	if(inBounds(pc.xMouse, pc.yMouse)){
		draw_set_alpha(.5);
		draw_rectangle_color(pc.xMouse * ww.xPix, pc.yMouse * ww.yPix, 
			pc.xMouse * ww.xPix + ww.xPix,
			pc.yMouse * ww.yPix + ww.yPix,
			c_yellow, c_yellow, c_yellow, c_yellow, false);
		draw_set_alpha(1);
	}
	*/
	
}





if(ww.state == State.play){ 
	
	drawBar(10, 530, 200, 30, pc.hp, pc.hpMax, c_red, c_maroon, "HP " + string(ceil(pc.hp)));
	
	drawBar(220, 530, 200, 30, pc.mp, pc.mpMax, c_aqua, c_blue, "MP " + string(floor(pc.mp)));
	
	if(ww.portal != noone){
		drawBar(1110, 530, 200, 30, ww.portal.hp, ww.portal.hpMax, c_orange, c_purple, "FOE");
	}
	
	//draw_text(420, 540, "STR " + string(getStr(pc)));
	//draw_text(620, 540, "DEX " + string(getDex(pc)));
	
	
}