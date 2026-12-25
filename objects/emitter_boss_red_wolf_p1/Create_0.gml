event_inherited();

attack_0 = function(){//蓝针
	live_name = "emitter_boss_red_wolf_p1:attack_0";
	live;
	if(attack_time = 1){
		mark.SetSequence(seq_enemy_boss_large_2_p1_attack_1_intro);
	}
	if(attack_time = 13){
		mark.SetSequence(seq_enemy_boss_large_2_p1_attack_1);
		pp = Player_GetPos();
		During(13,13+48,2,function(idx){
			if(idx < 13){
				xx = x - 174;
			}
			else{
				xx = x + 174;
			}
			yy = y + 30;
			for(i=0;i<5;i+=1){
				dd = point_direction(xx,yy,pp[0],pp[1]);
				if(i = 0)dd -= 20;
				if(i = 1)dd -= 10;
				if(i = 3)dd += 10;
				if(i = 4)dd += 20;
				blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
				blt.image_angle = dd;
				blt.direction = dd;
				spd = 15;
				if(i = 2)spd += 3;
				blt.image_xscale = 0;
				Anim_Create(blt,"image_xscale",0,0,0,1,5);
				Anim_Create(blt,"speed",0,0,0,spd,6);
			}
		});
	}
	if(attack_time = 61){
		mark.SetSequence(seq_enemy_boss_large_2_p1_attack_1_outro);
	}
	if(attack_time = 75){
		end_attack();
	}
}
	
attack_1 = function(){//四向旋转散射
	if(attack_time = 1){
		mark.SetSequence(seq_enemy_boss_large_2_p1_attack_2_intro);
		dd0 = 0;
		Anim_Create(id,"dd0",0,0,0,1.2,40);
		During(attack_time,40+attack_time,3,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd0+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = -dddd;
				blt.direction = -dddd;
				blt.speed = 8;
			}
		});
	}
	if(attack_time = 8){
		dd1 = 0;
		Anim_Create(id,"dd1",0,0,0,1,40);
		During(attack_time,40+attack_time,3,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd1+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = -dddd;
				blt.direction = -dddd;
				blt.speed = 8;
			}
		});
	}
	if(attack_time = 15){
		dd2 = 0;
		Anim_Create(id,"dd2",0,0,0,0.8,40);
		During(attack_time,40+attack_time,3,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd2+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = -dddd;
				blt.direction = -dddd;
				blt.speed = 8;
			}
		});
	}
	if(attack_time = 61){
		dd3 = 0;
		Anim_Create(id,"dd3",0,0,0,1.2,40);
		During(attack_time,40+attack_time,3,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd3+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = dddd;
				blt.direction = dddd;
				blt.speed = 8;
			}
		});
	}
	if(attack_time = 68){
		dd4 = 0;
		Anim_Create(id,"dd4",0,0,0,1,40);
		During(attack_time,40+attack_time,3,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd4+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = dddd;
				blt.direction = dddd;
				blt.speed = 8;
			}
		});
	}
	if(attack_time = 75){
		dd5 = 0;
		Anim_Create(id,"dd5",0,0,0,0.8,40);
		During(attack_time,40+attack_time,3,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd5+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = dddd;
				blt.direction = dddd;
				blt.speed = 8;
			}
		});
		mark.SetSequence(seq_enemy_boss_large_2_p1_attack_2_outro);
	}
	if(attack_time = 90){
		end_attack();
	}
}
	
attack_2 = function(){//激光
	live_name = "emitter_boss_red_wolf_p1:attack_2";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		mark.SetSequence(seq_enemy_boss_large_2_p1_attack_1_intro);
	}
	if(attack_time = 13){
		mark.SetSequence(seq_enemy_boss_large_2_p1_attack_1);
		ll = MakeEnemyLaser(1,x+174,y+30,2,,60,20);
		During(13+60,13+60+30,5,function(){
			dd = -45;
			for(i=0;i<4;i+=1){
				ddd = dd + (2-i)*10;
				blt = MakeEnemyBullet(x+174,y+30,bullet_enemy_normal,spr_bullet_enemy_normal_2);
				blt.image_angle = ddd;
				blt.direction = ddd;
				blt.speed = 10;
				with(blt){
					bounce = 0;
					custom_function = function(){
						if(x >= room_width){
							x = room_width*2-x;
							hspeed *= -1;
							image_angle = direction;
							speed *= 2;
							bounce = 1;
						}
					}
				}
			}
		});
	}
	if(attack_time = 25){
		ll = MakeEnemyLaser(1,x-174,y+30,2,,60,20);
		During(25+60,25+60+30,5,function(){
			dd = 45+180;
			for(i=0;i<4;i+=1){
				ddd = dd + (2-i)*10;
				blt = MakeEnemyBullet(x-174,y+30,bullet_enemy_normal,spr_bullet_enemy_normal_2);
				blt.image_angle = ddd;
				blt.direction = ddd;
				blt.speed = 10;
				with(blt){
					bounce = 0;
					custom_function = function(){
						if(x <= 0){
							x = -x;
							hspeed *= -1;
							image_angle = direction;
							speed *= 2;
							bounce = 1;
						}
					}
				}
			}
		});
	}
	if(attack_time = 120){
		mark.SetSequence(seq_enemy_boss_large_2_p1_attack_1_outro);
	}
	if(attack_time = 130){
		MoveEnemy(true);
		end_attack();
	}
}
	
attack_3 = function(){//散射
	live_name = "emitter_boss_red_wolf_p1:attack_3";
	live;
	if(attack_time = 1){
		mark.SetSequence(seq_enemy_boss_large_2_p1_attack_0);
		During(0,20,8,function(idx){
			for(i=0;i<2;i+=1){
				xx = x-100+200*i;
				yy = y+70;
				for(j=0;j<7;j+=1){
					dd = -90+(3-j)*10;
					blt = MakeEnemyBullet(xx,yy,bullet_enemy_normal);
					blt.direction = dd;
					blt.speed = 20;
					Anim_Create(blt,"speed",0,0,blt.speed,-12-(j mod 2)*3-idx,0,10);
					if(j = 3){
						blt.duration = 60;
						with(blt){
							custom_function = function(){
								if(duration = 1){
									for(i=0;i<4;i+=1){
										blt = MakeEnemyBullet(x,y,bullet_enemy_normal);
										blt.direction = direction+i*90;
										blt.speed = 6;
										Anim_Create(blt,"speed",0,0,blt.speed,-blt.speed,20,,function(){
											pp = Player_GetPos();
											direction = point_direction(x,y,pp[0],pp[1]);
											Anim_Create(id,"speed",0,0,0,10,10);
										});
									}
								}
							}
						}
					}
				}
			}
		});
	}
	if(attack_time = 60){
		end_attack();
	}
}

var a0 = create_attack(0, attack_0,20);
var a1 = create_attack(1, attack_1,20);
var a2 = create_attack(2, attack_2,20);
var a3 = create_attack(3, attack_3,20);

fixed_sequence = [a0,a1,a2,a3];
random_pool = [a0,a1,a2,a3]