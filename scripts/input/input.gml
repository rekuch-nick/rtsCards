function input(){
	
	gamepadID = 0;
	var gp_num = gamepad_get_device_count();
	for (var i = 0; i < gp_num; i++;) {
		if gamepad_is_connected(i) {
			gamepadID = i;
		}
	}
	
	
	xIn = 0;
	yIn = 0;
	
	xMouse = floor(mouse_x / ww.xPix);
	yMouse = floor(mouse_y / ww.yPix);
	
	
	if(keyboard_check(vk_left) || keyboard_check(ord("A")) ||
								gamepad_button_check(gamepadID, gp_padl) || 
								gamepad_axis_value(gamepadID, gp_axislh) < -.5 ){
		xIn --;
	}
	
	if(keyboard_check(vk_right) || keyboard_check(ord("D")) ||
								gamepad_button_check(gamepadID, gp_padr) || 
								gamepad_axis_value(gamepadID, gp_axislh) > .5 ){
	
		xIn ++;
	}
	
	if(keyboard_check(vk_down) || keyboard_check(ord("S")) ||
								gamepad_button_check(gamepadID, gp_padd) || 
								gamepad_axis_value(gamepadID, gp_axislv) > .5 ){
		yIn ++;
	}
	
	if(keyboard_check(vk_up) || keyboard_check(ord("W")) ||
								gamepad_button_check(gamepadID, gp_padu) || 
								gamepad_axis_value(gamepadID, gp_axislv) < -.5 ){
		yIn --;
	}
	
	
	pressedOK = keyboard_check_pressed(vk_enter) || gamepad_button_check_pressed(gamepadID, gp_face1);

	lClick = mouse_check_button_pressed(mb_left);
	rClick = mouse_check_button_pressed(mb_right);
	
}