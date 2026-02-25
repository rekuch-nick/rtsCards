



if(pc.pressedOK || pc.lClick){
	instance_destroy();
	ww.state = State.play;
	worldGen();
}