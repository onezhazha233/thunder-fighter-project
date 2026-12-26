live;
//desperate bastion +1/2/3
ArmorAbility = function(type,exarg=0){
	if(type = 1){
		if(random(1) < 0.4){
			Player_SetShield(global.quantum_shield_duration/2,false);
		}
		return exarg;
	}
}