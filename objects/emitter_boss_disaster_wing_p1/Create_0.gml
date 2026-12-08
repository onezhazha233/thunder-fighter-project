event_inherited();

attack_empty_60 = function(){//60帧前摇
	if(attack_time = 60){
		end_attack();
	}
}

attack_0 = function(){//二向旋转散射
	live_name = "emitter_boss_disaster_wing_p1:attack_0";
	live;
	if(attack_time = 1){
		During(1,50,2,function(idx){
			for(i=0;i<4;i+=1){
				blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
				blt.direction = idx*20-20*1.5+20*i;
				blt.speed = 5;
				Anim_Create(blt,"speed",0,0,5,10,10,40);
				blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
				blt.direction = idx*20-20*1.5+20*i+180;
				blt.speed = 5;
				Anim_Create(blt,"speed",0,0,5,10,10,40);
			}
		});
	}
	if(attack_time = 70){
		end_attack();
	}
}

attack_1 = function(){//延迟散射
	live_name = "emitter_boss_disaster_wing_p1:attack_1";
	live;
	if(attack_time = 1){
		During(1,30,5,function(){
			var _pgp = Player_GetPos();
			dir = point_direction(x,y,_pgp[0],_pgp[1]);
			var blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
			blt.image_xscale = 2;
			blt.image_yscale = 2;
			blt.direction = dir;
			blt.speed = point_distance(x,y,_pgp[0],_pgp[1])/60;
			blt.duration = 60;
			blt.ii = time;
			with(blt){
				custom_function = function(){
					if(duration < 10&&duration mod 3 = 0){
						image_xscale -= 0.5;
						image_yscale -= 0.5;
						_pgp = Player_GetPos();
						for(var i=0;i<5;i+=1){
							var s = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
							s.mark = other.mark;
							s.direction = i*72 + point_direction(x,y,_pgp[0],_pgp[1]);
							s.speed = 12;
						}
					}
				}
			}
		});
	}
	if(attack_time = 40){
		end_attack();
	}
}

attack_2 = function(){//连射狙
	live_name = "emitter_boss_disaster_wing_p1:attack_2";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		var _pgp = Player_GetPos();
		aim_dir = point_direction(x,y,_pgp[0],_pgp[1]);
		During(1, 40, 4, function(_idx, _t){
			for(var _wi = 0; _wi < 2; _wi += 1){
				for(var _wj = 0; _wj < 5; _wj += 1){
					var _blt = MakeEnemyBullet(x-67+134*_wi,y+12,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
					_blt.direction = aim_dir-10+5*_wj;
					_blt.speed = 15;
				}
			}
		});
	}
	if(attack_time = 40){
		MoveEnemy(true);
		end_attack();
	}
}

attack_3 = function(){//机炮
	live_name = "emitter_boss_disaster_wing_p1:attack_3";
	live;
	if(attack_time = 1){
		mark.move_range[3] -= 500;
		mark.SetSequence(seq_enemy_boss_large_og4_p1_attack_intro);
		bb = 0;
	}
	if(attack_time = 60){
		mark.SetSequence(seq_enemy_boss_large_og4_p1_attack);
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

attack_4 = function(){//激光
	live_name = "emitter_boss_disaster_wing_p1:attack_4";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		MakeEnemyLaser(0,x-67,y+12,0,-90,40,30);
		MakeEnemyLaser(0,x+67,y+12,0,-90,40,30);
		MakeEnemyLaser(0,x-29,y+40,0,-90,40,30);
		MakeEnemyLaser(0,x+29,y+40,0,-90,40,30);
	}
	if(attack_time = 80){
		MoveEnemy(true);
		end_attack();
	}
}

attack_5 = function(){//火炮
	live_name = "emitter_boss_disaster_wing_p1:attack_5";
	live;
	if(attack_time = 1){
		mark.move_range[3] -= 500;
	}
	if(attack_time = 20){
		sc = MakeEnemyBullet(x,y,bullet_enemy_disaster_wing_gatling);
		sc.duration = 120;
	}
	if(attack_time = 50){
		if(sc.x < room_width/2){
			sc.hspeed = 2;
		}
		else{
			sc.hspeed = -2;
		}
		sc = MakeEnemyBullet(x,y,bullet_enemy_disaster_wing_gatling);
		sc.duration = 120;
		sc.image_xscale = -1;
	}
	if(attack_time = 80){
		if(sc.x < room_width/2){
			sc.hspeed = 2;
		}
		else{
			sc.hspeed = -2;
		}
		sc = MakeEnemyBullet(x,y,bullet_enemy_disaster_wing_gatling);
		sc.duration = 120;
	}
	if(attack_time = 110){
		if(sc.x < room_width/2){
			sc.hspeed = 2;
		}
		else{
			sc.hspeed = -2;
		}
		mark.SetMoveInfo();
		end_attack();
	}
}

attack_6 = function(){//方阵扩散
	live_name = "emitter_boss_disaster_wing_p1:attack_6";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		During(1, 60, 20, function(_idx, _t){
			// 6x6 点阵的**外圈**正好 20 个点（36 - 4x4 = 20）
			var _gap    = 26;     // 相邻子弹间距
			var _rot    = 45-(_idx=1 ? 45 : 0);     // 整个方阵旋转角
			var _expand = 0.1;   // 最大速度 = 该点到中心距离 x 系数
			var _ramp   = 10;     // 从静止加速到最大速度的帧数
			for(var _gi = 0; _gi < 6; _gi += 1){
				for(var _gj = 0; _gj < 6; _gj += 1){
					// 跳过内部的 4x4，只留外圈
					if(_gi > 0 && _gi < 5 && _gj > 0 && _gj < 5) continue;

					// 以方阵中心为原点的局部偏移
					var _lx = (_gi - 2.5) * _gap;
					var _ly = (_gj - 2.5) * _gap;

					// 绕中心旋转 _rot 度，得到该点的朝外方向与距离
					var _len = point_distance(0, 0, _lx, _ly);
					var _ang = point_direction(0, 0, _lx, _ly) + _rot;

					// 20 发全部在 boss 中心生成，再从中心向外铺开
					var _blt = MakeEnemyBullet(x, y, bullet_enemy_normal, spr_bullet_enemy_darkgreen);
					_blt.direction = _ang;
					_blt.speed = 0;

					// 速度从 0 缓加速到 距离x系数：
					// 每个点的速度与自身半径成正比 → 整体是相似放大，方阵不变形
					Anim_Create(_blt, "speed", 0, 0, 0, _len * _expand, _ramp);
				}
			}
		});
	}
	if(attack_time = 60){
		MoveEnemy(true);
		end_attack();
	}
}
	
attack_7 = function(){//两侧扩散
	live_name = "emitter_boss_disaster_wing_p1:attack_7";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		During(1,40,3,function(idx,time){
			for(i=0;i<10;i+=1){
				blt = MakeEnemyBullet(x-64,y-25,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
				blt.direction = 180 - 5*(i-4.5);
				blt.speed = 5;
				blt.auto_destroy_delay = 20;
				Anim_Create(blt,"direction",0,0,blt.direction,-90*(i-4.5),150);
				Anim_Create(blt,"speed",0,0,blt.speed,15,abs(i-4.5)*10,40);
				blt = MakeEnemyBullet(x+64,y-25,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
				blt.direction = 5*(i-4.5);
				blt.speed = 5;
				blt.auto_destroy_delay = 20;
				Anim_Create(blt,"direction",0,0,blt.direction,90*(i-4.5),150);
				Anim_Create(blt,"speed",0,0,blt.speed,15,abs(i-4.5)*10,40);
			}
		});
	}
	if(attack_time = 50){
		MoveEnemy(true);
		end_attack();
	}
}

var ae = create_attack(999,attack_empty_60);
var a0 = create_attack(0,attack_0,10);
var a1 = create_attack(1,attack_1,60);
var a2 = create_attack(2,attack_2,10);
var a3 = create_attack(3,attack_3,10);
var a4 = create_attack(4,attack_4,20);
var a5 = create_attack(5,attack_5,130);
var a6 = create_attack(6,attack_6,20);
var a7 = create_attack(6,attack_7,20);

fixed_sequence = [ae,a1,a2,a0,a4,a6,a5,a3,a7];
random_pool = [a0,a1,a2,a3,a4,a5,a6,a7]