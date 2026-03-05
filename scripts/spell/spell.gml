function spell(n){
	var s = {
		nam: n,
		cdMax: 300,
		img: imgBlank,
		obj: noone,
	}
	
	if(n == "Fire"){
		s.cdMax = 30;
		s.img = imgEffFirebolt;
		s.obj = objShotFire;
	}
	
	if(n == "Ice"){
		s.cdMax = 30;
		s.img = imgEffIcebolt;
		s.obj = objShotFire;
	}
	
	if(n == "Golem"){
		s.cdMax = 90;
		s.img = imgAlyGolem;
		s.obj = objAly;
	}
	
	if(n == "Snake"){
		s.cdMax = 90;
		s.img = imgAlyGolem;
		s.obj = objAly;
	}
	
	
	return s;
}