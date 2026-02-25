function melee(m){
	
	waitTime = meleeTimeMax;
	charBumpTowardsChar(m);
	var pow = str;
	m.hp -= pow;
	var refDmg = ceil(m.reflectDmg * pow);
	hp -= refDmg;

}