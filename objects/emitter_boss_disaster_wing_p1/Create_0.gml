live;
event_inherited();

attack_empty_60 = function(){//60帧前摇
	if(attack_time = 60){
		end_attack();
	}
}

attack_0 = function(){
	
	if(attack_time = 40){
		end_attack();
	}
}

attack_1 = function(){
	
	if(attack_time = 90){
		end_attack();
	}
}

attack_2 = function(){
	
	if(attack_time = 40){
		MoveEnemy(true);
		end_attack();
	}
}

attack_3 = function(){//机炮 210
	if(attack_time = 1){
		mark.move_range[3] -= 500;
		mark.SetSequence(seq_enemy_boss_large_og0_p1_attack_intro);
	}
	if(attack_time = 60){
		mark.SetSequence(seq_enemy_boss_large_og0_p1_attack);
	}
	if(attack_time > 60 && attack_time < 180){
		if(attack_time mod 4 = 0){
			var blt = MakeEnemyBullet(x,y+50,bullet_enemy_umbra_apex);
			blt.vspeed = 45;
		}
	}
	if(attack_time = 180){
		mark.SetMoveInfo();
		mark.SetIdle();
	}
	if(attack_time = 210){
		end_attack();
	}
}

attack_4 = function(){//激光 80
	if(attack_time = 1){
		MoveEnemy(false);
		l = MakeEnemyLaser(0,x-32,y+25,1,-90,40,30); // 小激光，红色，角度-90，延迟40，持续时间30
		l = MakeEnemyLaser(0,x+32,y+25,1,-90,40,30); // 小激光，红色，角度-90，延迟40，持续时间30
	}
	if(attack_time = 80){
		MoveEnemy(true);
		end_attack();
	}
}

attack_5 = function(){
	
	if(attack_time = 90){
		mark.SetMoveInfo();
		end_attack();
	}
}

attack_6 = function(){
	
	if(attack_time = 90){
		MoveEnemy(true);
		end_attack();
	}
}
	
var ae = create_attack(999, attack_empty_60);
var a0 = create_attack(0, attack_0,20);
var a1 = create_attack(1, attack_1,10);
var a2 = create_attack(2, attack_2,10);
var a3 = create_attack(3, attack_3,10);
var a4 = create_attack(4, attack_4,40);
var a5 = create_attack(5, attack_5,90);
var a6 = create_attack(6, attack_6,60);

fixed_sequence = [ae,a1,a2,a0,a4,a6,a5,a3];
random_pool = [a0,a1,a2,a3,a4,a5,a6]