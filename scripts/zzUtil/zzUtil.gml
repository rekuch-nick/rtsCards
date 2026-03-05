enum State { title, play, pause }

enum AI { simple, ranged, vert }

function inBounds(a, b){
	return a >= 0 && b >= 0 && a < ww.W && b < ww.H;
}

function roll(n){
	return irandom_range(0, 99) < n;
}


function drawBar(xx, yy, w, h, val, maxVal, colTop, colBot, txt){
	draw_rectangle_color(xx, yy, xx + w, yy + h, c_black, c_black, c_black, c_black, false);
	var wAdjusted = (w - 8) * (val / maxVal);
	draw_rectangle_color(xx + 4, yy + 4, xx + 4 + wAdjusted, yy + h - 4, colTop, colTop, colBot, colBot, false);
	draw_text(xx + 8, yy + 8, txt);
}

function mouseOnMe(){
	if(mouse_x >= x && mouse_x < x + sprite_width){
		if(mouse_y >= y && mouse_y < y + sprite_height){
			return true;
		}
	}
	return false;
}