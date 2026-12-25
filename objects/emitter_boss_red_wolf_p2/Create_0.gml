event_inherited();

attack_0 = function(){//四向旋转散射
	live_name = "emitter_boss_red_wolf_p2:attack_0";
	live;
	if(attack_time = 1){
		dd0 = 0;
		Anim_Create(id,"dd0",0,0,0,1.2,30);
		During(attack_time,30+attack_time,2,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd0+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = -dddd;
				blt.direction = -dddd;
				blt.speed = 9;
			}
		});
	}
	if(attack_time = 8){
		dd1 = 0;
		Anim_Create(id,"dd1",0,0,0,1,30);
		During(attack_time,30+attack_time,2,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd1+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = -dddd;
				blt.direction = -dddd;
				blt.speed = 9;
			}
		});
	}
	if(attack_time = 15){
		dd2 = 0;
		Anim_Create(id,"dd2",0,0,0,0.8,30);
		During(attack_time,30+attack_time,2,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd2+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = -dddd;
				blt.direction = -dddd;
				blt.speed = 9;
			}
		});
	}
	if(attack_time = 51){
		dd3 = 0;
		Anim_Create(id,"dd3",0,0,0,1.2,30);
		During(attack_time,30+attack_time,2,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd3+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = dddd;
				blt.direction = dddd;
				blt.speed = 9;
			}
		});
	}
	if(attack_time = 58){
		dd4 = 0;
		Anim_Create(id,"dd4",0,0,0,1,30);
		During(attack_time,30+attack_time,2,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd4+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = dddd;
				blt.direction = dddd;
				blt.speed = 9;
			}
		});
	}
	if(attack_time = 65){
		dd5 = 0;
		Anim_Create(id,"dd5",0,0,0,0.8,30);
		During(attack_time,30+attack_time,2,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd5+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = dddd;
				blt.direction = dddd;
				blt.speed = 9;
			}
		});
	}
	if(attack_time = 101){
		dd0 = 0;
		Anim_Create(id,"dd0",0,0,0,1.2,30);
		During(attack_time,30+attack_time,2,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd0+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = -dddd;
				blt.direction = -dddd;
				blt.speed = 9;
			}
		});
	}
	if(attack_time = 108){
		dd1 = 0;
		Anim_Create(id,"dd1",0,0,0,1,30);
		During(attack_time,30+attack_time,2,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd1+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = -dddd;
				blt.direction = -dddd;
				blt.speed = 9;
			}
		});
	}
	if(attack_time = 115){
		dd2 = 0;
		Anim_Create(id,"dd2",0,0,0,0.8,30);
		During(attack_time,30+attack_time,2,function(){
			for(i=0;i<4;i+=1){
				ddd = 360/4;
				dddd = ddd*dd2+ddd*i;
				blt = MakeEnemyBullet(x,y-42,bullet_enemy_normal,spr_bullet_enemy_normal_1);
				blt.image_angle = -dddd;
				blt.direction = -dddd;
				blt.speed = 9;
			}
		});
	}
	if(attack_time = 180){
		end_attack();
	}
}
	
attack_1 = function(){//激光
	live_name = "emitter_boss_red_wolf_p2:attack_1";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		mark.SetSequence(seq_enemy_boss_large_2_p2_attack_3_intro);
		
	}
	if(attack_time = 20){
		ll = MakeEnemyLaser(2,x,y+70,2,,100,160);
		ll.wave_effect = true;
	}
	if(attack_time = 120){
		mark.SetSequence(seq_enemy_boss_large_2_p2_attack_3);
		During(120,250,5,function(idx,frame){
			dd = -35;
			for(i=0;i<4;i+=1){
				ddd = dd + (2-i)*10+sin(frame/12)*4;
				blt = MakeEnemyBullet(x,y+70,bullet_enemy_normal,spr_bullet_enemy_normal_2);
				blt.image_angle = ddd;
				blt.direction = ddd;
				blt.speed = 15;
				with(blt){
					bounce = 0;
					custom_function = function(){
						if(x >= room_width){
							x = room_width*2-x;
							hspeed *= -1;
							image_angle = direction;
							speed *= 1.2;
							bounce = 1;
						}
					}
				}
				ddd = -dd - (2-i)*10+180-sin(frame/12)*4;
				blt = MakeEnemyBullet(x,y+70,bullet_enemy_normal,spr_bullet_enemy_normal_2);
				blt.image_angle = ddd;
				blt.direction = ddd;
				blt.speed = 15;
				with(blt){
					bounce = 0;
					custom_function = function(){
						if(x <= 0){
							x = -x;
							hspeed *= -1;
							image_angle = direction;
							speed *= 1.2;
							bounce = 1;
						}
					}
				}
			}
		});
	}
	if(attack_time = 300){
		mark.SetSequence(seq_enemy_boss_large_2_p2_attack_3_outro);
	}
	if(attack_time = 330){
		MoveEnemy(true);
		end_attack();
	}
}
	
attack_2 = function(ina6=false){//四蓝针
	live_name = "emitter_boss_red_wolf_p2:attack_2";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		mark.SetSequence(seq_enemy_boss_large_2_p2_attack_2_intro);
	}
	if(attack_time = 20+ina6*20){
		mark.SetSequence(seq_enemy_boss_large_2_p2_attack_2);
		During(20+ina6*20,60+ina6*20,3,function(){
			blt = MakeEnemyBullet(x-117,y-188,bullet_enemy_blueneedle,,1);
			blt.image_angle = -100;
			blt.direction = -100;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			blt = MakeEnemyBullet(x-69,y-170,bullet_enemy_blueneedle,,1);
			blt.image_angle = -90;
			blt.direction = -90;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			blt = MakeEnemyBullet(x+69,y-170,bullet_enemy_blueneedle,,1);
			blt.image_angle = -90;
			blt.direction = -90;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			blt = MakeEnemyBullet(x+117,y-188,bullet_enemy_blueneedle,,1);
			blt.image_angle = -80;
			blt.direction = -80;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
		});
	}
	if(attack_time = 70+ina6*20){
		During(70+ina6*20,110+ina6*20,3,function(){
			blt = MakeEnemyBullet(x-117,y-188,bullet_enemy_blueneedle,,1);
			blt.image_angle = -100;
			blt.direction = -100;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				time = 0;
				custom_function = function(){
					time += 1;
					if(time = 10){
						blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle,,1);
						blt.image_angle = direction+5;
						blt.direction = direction+5;
						blt.speed = speed;
						image_angle -= 5;
						direction -= 5;
					}
				}
			}
			blt = MakeEnemyBullet(x-69,y-170,bullet_enemy_blueneedle,,1);
			blt.image_angle = -90;
			blt.direction = -90;
			blt.speed = 15;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				time = 0;
				custom_function = function(){
					time += 1;
					if(time = 20){
						blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle,,1);
						blt.image_angle = direction+5;
						blt.direction = direction+5;
						blt.speed = speed;
						image_angle -= 8;
						direction -= 8;
					}
				}
			}
			blt = MakeEnemyBullet(x+69,y-170,bullet_enemy_blueneedle,,1);
			blt.image_angle = -90;
			blt.direction = -90;
			blt.speed = 15;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				time = 0;
				custom_function = function(){
					time += 1;
					if(time = 20){
						blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle,,1);
						blt.image_angle = direction+5;
						blt.direction = direction+5;
						blt.speed = speed;
						image_angle -= 8;
						direction -= 8;
					}
				}
			}
			blt = MakeEnemyBullet(x+117,y-188,bullet_enemy_blueneedle,,1);
			blt.image_angle = -80;
			blt.direction = -80;
			blt.speed = 15;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				time = 0;
				custom_function = function(){
					time += 1;
					if(time = 10){
						blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle,,1);
						blt.image_angle = direction+5;
						blt.direction = direction+5;
						blt.speed = speed;
						image_angle -= 5;
						direction -= 5;
					}
				}
			}
		});
	}
	if(time = 110){
		mark.SetSequence(seq_enemy_boss_large_2_p2_attack_2_outro);
	}
	if(ina6 = false){
		if(attack_time = 130){
			MoveEnemy(true);
			end_attack();
		}
	}
}
	
attack_3 = function(){//散射
	live_name = "emitter_boss_red_wolf_p2:attack_3";
	live;
	if(attack_time = 1||attack_time = 60){
		mark.SetSequence(seq_enemy_boss_large_2_p2_attack_0);
		During(attack_time,attack_time+20,8,function(idx){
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
	if(attack_time = 150){
		end_attack();
	}
}
	
attack_4 = function(){//蓝针狙加四向延迟散射
	live_name = "emitter_boss_red_wolf_p2:attack_4";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		mark.SetSequence(seq_enemy_boss_large_2_p2_attack_1);
		pp = Player_GetPos();
		dd = point_direction(x,y,pp[0],pp[1]);
		During(0,52,2,function(idx,frame){
			if(frame < 18){
				blt = MakeEnemyBullet(x-190,y+50,bullet_enemy_blueneedle,,1);
				blt.image_angle = dd;
				blt.direction = dd;
				blt.image_xscale = 0;
				Anim_Create(blt,"image_xscale",0,0,0,1,5);
				Anim_Create(blt,"speed",0,0,0,15,6);
				with(blt){
					time = 0;
					custom_function = function(){
						time += 1;
						if(time = 40){
							for(i=0;i<4;i+=1){
								blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle);
								blt.image_angle = image_angle+90*i+45;
								blt.direction = direction+90*i+45;
								Anim_Create(blt,"speed",0,0,0,speed,20,30);
								blt.image_xscale = 0;
								Anim_Create(blt,"image_xscale",0,0,0,1,10);
								Anim_Create(blt,"image_speed",0,0,0,1,0,30);
							}
						}
					}
				}
				blt = MakeEnemyBullet(x+190,y+50,bullet_enemy_blueneedle,,1);
				blt.image_angle = dd;
				blt.direction = dd;
				blt.speed = 15;
				blt.image_xscale = 0;
				Anim_Create(blt,"image_xscale",0,0,0,1,5);
				Anim_Create(blt,"speed",0,0,0,15,6);
				with(blt){
					time = 0;
					custom_function = function(){
						time += 1;
						if(time = 40){
							for(i=0;i<4;i+=1){
								blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle);
								blt.image_angle = image_angle+90*i+45;
								blt.direction = direction+90*i+45;
								Anim_Create(blt,"speed",0,0,0,speed,20,30);
								blt.image_xscale = 0;
								Anim_Create(blt,"image_xscale",0,0,0,1,10);
								Anim_Create(blt,"image_speed",0,0,0,1,0,30);
							}
						}
					}
				}
			}
			if(frame > 13&&frame < 31){
				blt = MakeEnemyBullet(x-235,y+35,bullet_enemy_blueneedle,,1);
				blt.image_angle = dd;
				blt.direction = dd;
				blt.speed = 15;
				blt.image_xscale = 0;
				Anim_Create(blt,"image_xscale",0,0,0,1,5);
				Anim_Create(blt,"speed",0,0,0,15,6);
				with(blt){
					time = 0;
					custom_function = function(){
						time += 1;
						if(time = 20){
							for(i=0;i<4;i+=1){
								blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle);
								blt.image_angle = image_angle+90*i+45;
								blt.direction = direction+90*i+45;
								Anim_Create(blt,"speed",0,0,0,speed,20,30);
								blt.image_xscale = 0;
								Anim_Create(blt,"image_xscale",0,0,0,1,10);
								Anim_Create(blt,"image_speed",0,0,0,1,0,30);
							}
						}
					}
				}
				blt = MakeEnemyBullet(x+235,y+35,bullet_enemy_blueneedle,,1);
				blt.image_angle = dd;
				blt.direction = dd;
				blt.speed = 15;
				blt.image_xscale = 0;
				Anim_Create(blt,"image_xscale",0,0,0,1,5);
				Anim_Create(blt,"speed",0,0,0,15,6);
				with(blt){
					time = 0;
					custom_function = function(){
						time += 1;
						if(time = 20){
							for(i=0;i<4;i+=1){
								blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle);
								blt.image_angle = image_angle+90*i+45;
								blt.direction = direction+90*i+45;
								Anim_Create(blt,"speed",0,0,0,speed,20,30);
								blt.image_xscale = 0;
								Anim_Create(blt,"image_xscale",0,0,0,1,10);
								Anim_Create(blt,"image_speed",0,0,0,1,0,30);
							}
						}
					}
				}
			}
			if(frame > 26&&frame < 44){
				blt = MakeEnemyBullet(x-210,y+40,bullet_enemy_blueneedle,,1);
				blt.image_angle = dd;
				blt.direction = dd;
				blt.speed = 15;
				blt.image_xscale = 0;
				Anim_Create(blt,"image_xscale",0,0,0,1,5);
				Anim_Create(blt,"speed",0,0,0,15,6);
				with(blt){
					time = 0;
					custom_function = function(){
						time += 1;
						if(time = 30){
							for(i=0;i<4;i+=1){
								blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle);
								blt.image_angle = image_angle+90*i+45;
								blt.direction = direction+90*i+45;
								Anim_Create(blt,"speed",0,0,0,speed,20,30);
								blt.image_xscale = 0;
								Anim_Create(blt,"image_xscale",0,0,0,1,10);
								Anim_Create(blt,"image_speed",0,0,0,1,0,30);
							}
						}
					}
				}
				blt = MakeEnemyBullet(x+210,y+40,bullet_enemy_blueneedle,,1);
				blt.image_angle = dd;
				blt.direction = dd;
				blt.speed = 15;
				blt.image_xscale = 0;
				Anim_Create(blt,"image_xscale",0,0,0,1,5);
				Anim_Create(blt,"speed",0,0,0,15,6);
				with(blt){
					time = 0;
					custom_function = function(){
						time += 1;
						if(time = 30){
							for(i=0;i<4;i+=1){
								blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle);
								blt.image_angle = image_angle+90*i+45;
								blt.direction = direction+90*i+45;
								Anim_Create(blt,"speed",0,0,0,speed,20,30);
								blt.image_xscale = 0;
								Anim_Create(blt,"image_xscale",0,0,0,1,10);
								Anim_Create(blt,"image_speed",0,0,0,1,0,30);
							}
						}
					}
				}
			}
			if(frame > 39&&frame < 52){
				blt = MakeEnemyBullet(x-180,y+50,bullet_enemy_blueneedle,,1);
				blt.image_angle = dd;
				blt.direction = dd;
				blt.speed = 15;
				blt.image_xscale = 0;
				Anim_Create(blt,"image_xscale",0,0,0,1,5);
				Anim_Create(blt,"speed",0,0,0,15,6);
				with(blt){
					time = 0;
					custom_function = function(){
						time += 1;
						if(time = 20){
							for(i=0;i<4;i+=1){
								blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle);
								blt.image_angle = image_angle+90*i+45;
								blt.direction = direction+90*i+45;
								Anim_Create(blt,"speed",0,0,0,speed,20,30);
								blt.image_xscale = 0;
								Anim_Create(blt,"image_xscale",0,0,0,1,10);
								Anim_Create(blt,"image_speed",0,0,0,1,0,30);
							}
						}
					}
				}
				blt = MakeEnemyBullet(x+180,y+50,bullet_enemy_blueneedle,,1);
				blt.image_angle = dd;
				blt.direction = dd;
				blt.speed = 15;
				blt.image_xscale = 0;
				Anim_Create(blt,"image_xscale",0,0,0,1,5);
				Anim_Create(blt,"speed",0,0,0,15,6);
				with(blt){
					time = 0;
					custom_function = function(){
						time += 1;
						if(time = 20){
							for(i=0;i<4;i+=1){
								blt = MakeEnemyBullet(x,y,bullet_enemy_blueneedle);
								blt.image_angle = image_angle+90*i+45;
								blt.direction = direction+90*i+45;
								Anim_Create(blt,"speed",0,0,0,speed,20,30);
								blt.image_xscale = 0;
								Anim_Create(blt,"image_xscale",0,0,0,1,10);
								Anim_Create(blt,"image_speed",0,0,0,1,0,30);
							}
						}
					}
				}
			}
		})
	}
	if(attack_time = 60){
		MoveEnemy(true);
		end_attack();
	}
}
	
attack_5 = function(){//六二二蓝针
	live_name = "emitter_boss_red_wolf_p2:attack_5";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		During(0,40,3,function(){
			xx = x - 86;
			yy = y - 88;
			dd = -180+15+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,10,6);
			dd = -180+15-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,10,6);
			xx = x + 86;
			dd = -15-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,10,6);
			dd = -15+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,10,6);
			
			xx = x - 80;
			yy = y - 77;
			dd = -180+45+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			dd = -180+45-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			xx = x + 80;
			dd = -45-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			dd = -45+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			
			xx = x - 72;
			yy = y - 67;
			dd = -180+75+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1.5,5);
			Anim_Create(blt,"speed",0,0,0,20,6);
			dd = -180+75-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1.5,5);
			Anim_Create(blt,"speed",0,0,0,20,6);
			xx = x + 72;
			blt.image_xscale = 1.5;
			dd = -75-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1.5,5);
			Anim_Create(blt,"speed",0,0,0,20,6);
			dd = -75+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1.5,5);
			Anim_Create(blt,"speed",0,0,0,20,6);
		});
		During(40,80,3,function(){
			xx = x - 66;
			yy = y + 75;
			dd = -180+30;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x <= 0){
						x = -x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			dd = -180+60;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x <= 0){
						x = -x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			xx = x + 66;
			dd = -30;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x >= room_width){
						x = room_width*2-x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			dd = -60;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x >= room_width){
						x = room_width*2-x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			
			xx = x - 64;
			yy = y + 100;
			dd = -180+20;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x <= 0){
						x = -x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			dd = -180+40;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x <= 0){
						x = -x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			xx = x + 64;
			dd = -20;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x >= room_width){
						x = room_width*2-x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			dd = -40;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x >= room_width){
						x = room_width*2-x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
		});
		During(80,120,3,function(idx){
			if(idx = 0){
				pp = Player_GetPos();
			}
			xx = x - 40;
			yy = y + 8;
			dd = point_direction(xx,yy,pp[0],pp[1]);
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			xx = x + 40;
			dd = point_direction(xx,yy,pp[0],pp[1]);
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
		});
	}
	if(attack_time = 120){
		MoveEnemy(true);
		end_attack();
	}
}
	
attack_6 = function(){//四加六二二蓝针
	live_name = "emitter_boss_red_wolf_p2:attack_6";
	live;
	attack_2(true);
	if(attack_time = 20){
		mark.SetSequence(seq_enemy_boss_large_2_p2_attack_2);
		During(20,60,3,function(){
			xx = x - 86;
			yy = y - 88;
			dd = -180+15+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,10,6);
			dd = -180+15-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,10,6);
			xx = x + 86;
			dd = -15-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,10,6);
			dd = -15+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,10,6);
			
			xx = x - 80;
			yy = y - 77;
			dd = -180+45+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			dd = -180+45-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			xx = x + 80;
			dd = -45-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			dd = -45+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			
			xx = x - 72;
			yy = y - 67;
			dd = -180+75+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1.5,5);
			Anim_Create(blt,"speed",0,0,0,20,6);
			dd = -180+75-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1.5,5);
			Anim_Create(blt,"speed",0,0,0,20,6);
			xx = x + 72;
			blt.image_xscale = 1.5;
			dd = -75-7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1.5,5);
			Anim_Create(blt,"speed",0,0,0,20,6);
			dd = -75+7;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1.5,5);
			Anim_Create(blt,"speed",0,0,0,20,6);
		});
		During(60,100,3,function(){
			xx = x - 66;
			yy = y + 75;
			dd = -180+30;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x <= 0){
						x = -x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			dd = -180+60;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x <= 0){
						x = -x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			xx = x + 66;
			dd = -30;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x >= room_width){
						x = room_width*2-x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			dd = -60;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x >= room_width){
						x = room_width*2-x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			
			xx = x - 64;
			yy = y + 100;
			dd = -180+20;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x <= 0){
						x = -x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			dd = -180+40;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x <= 0){
						x = -x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			xx = x + 64;
			dd = -20;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x >= room_width){
						x = room_width*2-x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
			dd = -40;
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			with(blt){
				bounce = 0;
				custom_function = function(){
					if(x >= room_width){
						x = room_width*2-x;
						hspeed *= -1;
						image_angle = direction;
						bounce = 1;
					}
				}
			}
		});
		During(120,160,3,function(idx){
			if(idx = 0){
				pp = Player_GetPos();
			}
			xx = x - 40;
			yy = y + 8;
			dd = point_direction(xx,yy,pp[0],pp[1]);
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
			xx = x + 40;
			dd = point_direction(xx,yy,pp[0],pp[1]);
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_blueneedle,,1);
			blt.image_angle = dd;
			blt.direction = dd;
			blt.image_xscale = 0;
			Anim_Create(blt,"image_xscale",0,0,0,1,5);
			Anim_Create(blt,"speed",0,0,0,15,6);
		});
	}
	if(attack_time = 180){
		MoveEnemy(true);
		end_attack();
	}
}

var a0 = create_attack(0,attack_0,20);
var a1 = create_attack(1,attack_1,20);
var a2 = create_attack(2,attack_2,20);
var a3 = create_attack(3,attack_3,20);
var a4 = create_attack(4,attack_4,20);
var a5 = create_attack(5,attack_5,20);
var a6 = create_attack(6,attack_6,20);

fixed_sequence = [a0,a1,a2,a3,a4,a5,a0,a1,a6];
random_pool = [a0,a1,a2,a3,a4,a5,a6]