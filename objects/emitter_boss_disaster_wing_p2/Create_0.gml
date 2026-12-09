event_inherited();

attack_empty_60 = function(){//60帧前摇
	if(attack_time = 60){
		end_attack();
	}
}

attack_0 = function(){//间断旋转正反散射
	if(attack_time = 1){
		MoveEnemy(false);
		dd = 0;
	}
	if(attack_time < 120){
		dd += (attack_time < 60 ? 1 : -2);
		if(attack_time mod 2 = 0){
			for(i=0;i<6;i+=1){
				if(attack_time mod 30 < 20){
					blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
					blt.direction = dd+i*60;
					blt.speed = 10;
					Anim_Create(blt,"speed",0,0,blt.speed,-3,30,20);
				}
				if(attack_time mod 22 < 15){
					blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
					blt.direction = -dd*1.2+i*60;
					blt.speed = 8;
					Anim_Create(blt,"speed",0,0,blt.speed,-3,20,30);
				}
			}
		}
	}
	if(attack_time = 150){
		MoveEnemy(true);
		end_attack();
	}
}

attack_1 = function(){//延迟散射
	if(attack_time = 1||attack_time = 45){
		pp = Player_GetPos();
		dd = point_direction(x,y,pp[0],pp[1]);
		for(i=0;i<4;i+=1){
			blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
			blt.direction = i*90+dd;
			blt.image_xscale = 2;
			blt.image_yscale = 2;
			blt.a = i;
			Anim_Create(blt,"speed",0,0,15,-15,30);
			with(blt){
				time = 0;
				aa = 0;
				custom_function = function(){
					time += 1;
					if(time >= 60-a*6&&time <= 110-a*6&&(time-a*6) mod 10 = 0){
						for(i=0;i<5;i+=1){
							blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
							blt.direction = direction + (aa*25+i*20)*(i mod 2 = 0 ? 1 : -1)+160;
							blt.image_angle = blt.direction;
							blt.speed = 10+(i mod 2 = 0 ? 2 : 0);
							Anim_Create(blt,"speed",0,0,speed,-speed/2+5,10,10);
							Anim_Create(blt,"speed",0,0,5,5+i,30,(60-i*5));
						}
						aa += 1;
						image_xscale -= 0.2;
						image_yscale -= 0.2;
					}
					if(time > 110-a*6)duration = 1;
				}
			}
		}
	}
	if(attack_time = 120){
		end_attack();
	}
}

attack_2 = function(){//两侧散射狙
	live_name = "emitter_boss_disaster_wing_p2:attack_2";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		var _pgp = Player_GetPos();
		dir = point_direction(x,y,_pgp[0],_pgp[1]);
		During(1,50,6,function(idx){
			dd = -90+idx*3-10;
			for(i=0;i<5;i+=1){
				if((i=0||i=4)||(idx mod 2 = 0)){
					blt = MakeEnemyBullet(x-80,y-12,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
					blt.direction = dd+i*5;
					blt.speed = 15;
				}
			}
			dd = -90-idx*3+10;
			for(i=0;i<5;i+=1){
				if((i=0||i=4)||(idx mod 2 = 0)){
					blt = MakeEnemyBullet(x+80,y-12,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
					blt.direction = dd-i*5;
					blt.speed = 15;
				}
			}
		});
	}
	if(attack_time = 70){
		MoveEnemy(true);
		end_attack();
	}
}

attack_3 = function(){//机炮加机关炮
	if(attack_time = 1){
		mark.move_range[3] -= 500;
		mark.SetSequence(seq_enemy_boss_large_og4_p2_attack_intro);
		dd = choose(0,1);
		sc = noone;
		if(dd = 0){
			sc = MakeEnemyBullet(x+130,y,bullet_enemy_disaster_wing_gatling);
		}
		else{
			sc = MakeEnemyBullet(x-130,y,bullet_enemy_disaster_wing_gatling);
		}
		sc.duration = 120;
		sc.delay = 40;
		sc.interval = 10;
		bb = 0;
		
	}
	if(attack_time > 1){
		if(instance_exists(sc)){
			if(dd = 0){
				sc.x = x + 130;
			}
			else{
				sc.x = x - 130;
			}
			sc.y = y;
		}
	}
	if(attack_time = 60){
		mark.SetSequence(seq_enemy_boss_large_og4_p2_attack);
	}
	if(attack_time > 60 && attack_time < 180){
		if(bb mod 4 = 3){
			blt = MakeEnemyBullet(x-12*1.2,y,bullet_enemy_disaster_wing);
			blt.vspeed = 16*2;
			blt = MakeEnemyBullet(x+12*1.2,y,bullet_enemy_disaster_wing);
			blt.vspeed = 16*2;
		}
		if(bb mod 4 = 2){
			blt = MakeEnemyBullet(x-22*1.2,y-15,bullet_enemy_disaster_wing);
			blt.vspeed = 21.5*2;
			blt = MakeEnemyBullet(x+22*1.2,y-15,bullet_enemy_disaster_wing);
			blt.vspeed = 21.5*2;
		}
		if(bb mod 4 = 1){
			blt = MakeEnemyBullet(x-34*1.2,y-30,bullet_enemy_disaster_wing);
			blt.vspeed = 27*2;
			blt = MakeEnemyBullet(x+34*1.2,y-30,bullet_enemy_disaster_wing);
			blt.vspeed = 27*2;
		}
		if(bb mod 4 = 0){
			blt = MakeEnemyBullet(x-45*1.2,y-45,bullet_enemy_disaster_wing);
			blt.vspeed = 32.5*2;
			blt = MakeEnemyBullet(x+45*1.2,y-45,bullet_enemy_disaster_wing);
			blt.vspeed = 32.5*2;
		}
		bb += 1;
	}
	if(attack_time = 180){
		mark.SetMoveInfo();
		mark.SetIdle();
	}
	if(attack_time = 210){
		end_attack();
	}
}

attack_4 = function(){//移动激光
	live_name = "emitter_boss_disaster_wing_p2:attack_4";
	live;
	if(attack_time = 1){
		mark.move_range[3] -= 700;
		blt[0] = MakeEnemyLaser(0,x-45,y+45,0,-90-30,40,60);
		blt[1] = MakeEnemyLaser(0,x+45,y+45,0,-90+30,40,60);
		blt[2] = MakeEnemyLaser(0,x-75,y+40,0,-90-30,40,60);
		blt[3] = MakeEnemyLaser(0,x+75,y+40,0,-90+30,40,60);
		blt[4] = MakeEnemyLaser(0,x,y+90,0,-90,40,90);
	}
	if(attack_time > 1){
		if(instance_exists(blt[0])){
			blt[0].x = x-45;
			blt[0].y = y+45;
		}
		if(instance_exists(blt[1])){
			blt[1].x = x+45;
			blt[1].y = y+45;
		}
		if(instance_exists(blt[2])){
			blt[2].x = x-75;
			blt[2].y = y+40;
		}
		if(instance_exists(blt[3])){
			blt[3].x = x+75;
			blt[3].y = y+40;
		}
		if(instance_exists(blt[4])){
			blt[4].x = x;
			blt[4].y = y+90;
		}
	}
	if(attack_time = 160){
		mark.SetMoveInfo();
		end_attack();
	}
}

attack_5 = function(){//火炮
	live_name = "emitter_boss_disaster_wing_p2:attack_5";
	live;
	if(attack_time = 1){
		mark.move_range[3] -= 500;
	}
	if(attack_time = 20){
		sc0 = MakeEnemyBullet(x-150,y,bullet_enemy_disaster_wing_gatling);
		sc0.duration = 80;
		sc1 = MakeEnemyBullet(x+150,y,bullet_enemy_disaster_wing_gatling);
		sc1.duration = 75;
		sc1.delay = 5;
		sc2 = MakeEnemyBullet(x-300,y+50,bullet_enemy_disaster_wing_gatling);
		sc2.duration = 80;
		sc3 = MakeEnemyBullet(x+300,y+50,bullet_enemy_disaster_wing_gatling);
		sc3.duration = 75;
		sc3.delay = 5;
		sc4 = MakeEnemyBullet(x,max(50,y-300),bullet_enemy_disaster_wing_gatling);
		sc4.duration = 75;
		sc4.delay = 20;
		sc4.delay = 5;
		sc4.range = 20;
	}
	if(attack_time = 50){
		if(x < room_width/2){
			sc0.hspeed = 1.8;
			sc0.image_xscale = -1;
			sc1.hspeed = 1.8;
			sc1.image_xscale = -1;
			sc2.hspeed = 1.8;
			sc2.image_xscale = -1;
			sc3.hspeed = 1.8;
			sc3.image_xscale = -1;
			sc4.hspeed = 1.8;
			sc4.image_xscale = -1;
		}
		else{
			sc0.hspeed = -1.8;
			sc1.hspeed = -1.8;
			sc2.hspeed = -1.8;
			sc3.hspeed = -1.8;
			sc4.hspeed = -1.8;
		}
		mark.SetMoveInfo();
	}
	if(attack_time = 170){
		end_attack();
	}
}

attack_6 = function(){//
	live_name = "emitter_boss_disaster_wing_p2:attack_6";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		
	}
	if(attack_time = 200){
		MoveEnemy(true);
		end_attack();
	}
}

attack_7 = function(){//导弹 180
	if(attack_time = 1){
		aa = 0;
		mark.SetSequence(seq_enemy_boss_large_og4_p2_attack_intro);
	}
	if(attack_time > 60&&attack_time mod 30 = 1&&attack_time < 180){
		aa = !aa;
		var base_dir = 90;
		if(Player_IsEnabled()){
			var _pgp = Player_GetPos();
			base_dir = point_direction(x,y,_pgp[0],_pgp[1]);
		}
		for(var k=0;k<4;k+=1){
			var m = MakeEnemyBullet(x,y,bullet_enemy_disaster_wing_lightning_ball);
			m.direction = base_dir + k*90+aa*45;
			m.image_angle = m.direction - 90;
			m.speed = 12;
			m.duration = 200;
			with(m){
				track_time = 60;
				age = 0;
				custom_function = function(){
					age += 1;
					if(age <= track_time && Player_IsEnabled()){
						//direction += (point_direction(x,y,player.x,player.y) - direction)/10;
						var _pgp = Player_GetPos();
						target_angle = point_direction(x,y,_pgp[0],_pgp[1]);
						direction += angle_difference(target_angle,direction)/10;
						image_angle = direction - 90;
					}
					if(age >= track_time){
						speed += 0.1;
					}
				}
			}
		}
	}
	if(attack_time = 180){
		mark.SetIdle();
		end_attack();
	}
}

attack_8 = function(){//散射导弹 400
	var move_time = 20;
	var side_fire_start = 60;
	var side_fire_end = 100;
	var side_interval = 3;
	var bottom_fire_start = 100;
	var bottom_fire_end = 300;
	var bottom_interval = 4;
	var end_time = 400;
	
	if(attack_time = 1){
		MoveEnemy(false);
		mark.SetSequence(seq_enemy_boss_large_og4_p2_attack_intro);
		var tx = room_width/2;
		var ty = room_height*0.2;
		Anim_Destroy(mark,"x");
		Anim_Destroy(mark,"y");
		Anim_Create(mark,"x",ANIM_TWEEN.LINEAR,ANIM_EASE.IN,mark.x,tx-mark.x,move_time);
		Anim_Create(mark,"y",ANIM_TWEEN.LINEAR,ANIM_EASE.IN,mark.y,ty-mark.y,move_time);
	}
	if(attack_time >= side_fire_start && attack_time <= side_fire_end){
		if((attack_time - side_fire_start) mod side_interval = 0){
			var spread = 20;
			var off0 = sin((attack_time+11)*987)*spread;
			var off1 = sin((attack_time+37)*987)*spread;
			var bl = MakeEnemyBullet(x,y,bullet_enemy_dark_assault_missile);
			bl.direction = 180 + off0;
			bl.image_angle = bl.direction - 90;
			bl.speed = 16;
			bl.inv_block = true;
			bl.duration = 60;
			var br = MakeEnemyBullet(x,y,bullet_enemy_dark_assault_missile);
			br.direction = 0 + off1;
			br.image_angle = br.direction - 90;
			br.speed = 16;
			br.inv_block = true;
			br.duration = 60;
		}
	}
	if(attack_time = bottom_fire_start){
		mark.SetIdle();
	}
	if(attack_time >= bottom_fire_start && attack_time <= bottom_fire_end){
		if((attack_time - bottom_fire_start) mod bottom_interval = 0){
			var base_dir = point_direction(0,room_height,room_width/2,800);
			var spread = 20;
			var offset0 = sin((attack_time+0)*1234)*spread;
			var offset1 = sin((attack_time+7)*1234)*spread;
			var b0 = MakeEnemyBullet(-400,room_height+400,bullet_enemy_dark_assault_missile);
			b0.direction = base_dir + offset0;
			b0.image_angle = b0.direction - 90;
			b0.speed = 14;
			b0.inv_block = true;
			b0.duration = 200;
			var b1 = MakeEnemyBullet(room_width+400,room_height+400,bullet_enemy_dark_assault_missile);
			b1.direction = 180-base_dir + offset1;
			b1.image_angle = b1.direction - 90;
			b1.speed = 14;
			b1.inv_block = true;
			b1.duration = 200;
		}
	}
	
	if(attack_time = end_time){
		MoveEnemy(true);
		end_attack();
	}
}

var ae = create_attack(999,attack_empty_60,40);
var a0 = create_attack(0,attack_0,30);
var a1 = create_attack(1,attack_1,30);
var a2 = create_attack(2,attack_2,20);
var a3 = create_attack(3,attack_3,40);
var a4 = create_attack(4,attack_4,20);
var a5 = create_attack(5,attack_5,200);
var a6 = create_attack(6,attack_6,110);
var a7 = create_attack(7,attack_7,170);
var a8 = create_attack(8,attack_8,30,0.7);

//fixed_sequence = [ae,a7,a2,a0,a6,a4,a8,a1,a3,a5];
//random_pool = [a0,a1,a2,a3,a4,a5,a6,a7,a8]

fixed_sequence = [ae,a6];