if(state != State.play){ return; }




if(mobCD > 0){
	mobCD --;
} else {
	if(spawnMob()){
		mobCD = 30;
	}
}