function getCard(nam){
	var c = {
		nam: nam,
		cost: 1,
		img: imgBlank,
		summon: noone,
		val: 1,
		proc: noone,
		isMana: false
	}
	
	
	if(nam == "Channel"){
		c.cost = 0;
		c.val = 3;
		c.img = imgIconChannel;
		c.isMana = true;
	}
	
	if(nam == "Mud Golem"){
		c.cost = 2;
		c.val = 1;
		c.img = imgAlyGolem;
		c.summon = objAly;
	}
	
	
	
	return c;
}