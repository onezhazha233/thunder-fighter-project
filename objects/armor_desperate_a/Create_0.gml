live;
//desperate shield
ArmorAbility = function(type,exarg=0){
	if(type = 1){
		if(random(1) < 0.1){
			Player_SetShield(global.quantum_shield_duration/2,false);
		}
		return exarg;
	}
}