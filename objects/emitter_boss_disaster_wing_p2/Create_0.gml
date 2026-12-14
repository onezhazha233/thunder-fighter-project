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
		dd += (attack_time < 60 ? 1 : -0.8);
		if(attack_time mod 2 = 0){
			for(i=0;i<6;i+=1){
				if(attack_time mod 30 < 25){
					blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
					blt.direction = dd+i*60;
					blt.speed = 10;
					Anim_Create(blt,"speed",0,0,blt.speed,5,30,20);
				}
				if(attack_time mod 22 < 15){
					blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
					blt.direction = -dd*1.2+i*60;
					blt.speed = 8;
					Anim_Create(blt,"speed",0,0,blt.speed,5,30,30);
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
	if(attack_time = 1){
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
	if(attack_time = 80){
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
			sc.image_xscale = -1;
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
	if(attack_time = 130){
		end_attack();
	}
}

attack_6 = function(){//斜方阵
	live_name = "emitter_boss_disaster_wing_p2:attack_6";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		ring    = [];    // 本招已经放下的方阵子弹
		ring_cx = x;     // 方阵中心锁定在开招时的 boss 位置
		ring_cy = y;
	}

	// 参数：边长 / 每边发数 / 旋转 / 描边帧数 / 平移 / 距离 / 停顿 / 收拢帧数
	var _side = 150;     // 正方形边长
	var _per  = 10;      // 每条边的子弹数
	var _rot  = 45;      // 旋转，45 = 菱形
	var _build = 20;     // 描边帧数
	var _move  = 30;     // 斜向平移帧数
	var _dist  = 150;    // 每组平移距离（沿斜向）
	var _wait  = 0;     // 到位后停顿帧数
	var _collapse = 15;  // 收拢到中心所需帧数

	// 四个斜方向：左上 / 右上 / 左下 / 右下
	var _dx = [-0.70711,  0.70711, -0.70711,  0.70711];
	var _dy = [-0.70711, -0.70711,  0.70711,  0.70711];

	// 第 1~20 帧：四条边同时向外描，每帧 2 个点，每点生成 4 份（四组完全重叠）
	if(attack_time >= 1 && attack_time <= _build){
		var _h    = _side * 0.5;

		// 四条边的起点 / 终点（未旋转，中心为原点）
		var _ax = [-_h,  _h,  _h, -_h];
		var _ay = [-_h, -_h,  _h,  _h];
		var _bx = [ _h,  _h, -_h, -_h];
		var _by = [-_h,  _h,  _h, -_h];

		for(var _n = 0; _n < 2; _n += 1){
			// 按「边号优先」轮转：e0k0, e1k0, e2k0, e3k0, e0k1 ... 四条边齐头并进
			var _idx = (attack_time - 1) * 2 + _n;   // 0 ~ 39
			var _e   = _idx mod 4;                   // 第几条边
			var _k   = _idx div 4;                   // 该边第几个点，0~9

			var _s  = _k / _per;                     // 0, 0.1 ... 0.9（角点留给下一条边）
			var _lx = lerp(_ax[_e], _bx[_e], _s);
			var _ly = lerp(_ay[_e], _by[_e], _s);

			var _len = point_distance(0, 0, _lx, _ly);
			var _ang = point_direction(0, 0, _lx, _ly) + _rot;
			var _px  = ring_cx + lengthdir_x(_len, _ang);
			var _py  = ring_cy + lengthdir_y(_len, _ang);

			// 同一个点生成 4 份，各自属于一组
			for(var _g = 0; _g < 4; _g += 1){
				var _blt = MakeEnemyBullet(_px, _py, bullet_enemy_normal, spr_bullet_enemy_darkgreen);
				_blt.speed = 0;
				_blt.ring_g = _g;
				array_push(ring, _blt);
			}
		}
	}

	// 第 20 帧起：四组分别朝四个斜向平移，30 帧走满 200px
	if(attack_time = _build){
		var _v = _dist / _move;
		for(var _i = 0; _i < array_length(ring); _i += 1){
			if(!instance_exists(ring[_i])) continue;
			var _b = ring[_i];
			Anim_Create(_b,"hspeed",0,0,_dx[_b.ring_g] * _v*2,-_dx[_b.ring_g] * _v*2,20);
			Anim_Create(_b,"vspeed",0,0,_dy[_b.ring_g] * _v*2,-_dy[_b.ring_g] * _v*2,20);
		}
	}

	// 停顿 10 帧后：朝各自方阵的中心收拢
	if(attack_time = _build + _move + _wait){
		for(var _i = 0; _i < array_length(ring); _i += 1){
			if(!instance_exists(ring[_i])) continue;
			var _b  = ring[_i];
			var _g  = _b.ring_g;
			var _tx = ring_cx + _dx[_g] * _dist;
			var _ty = ring_cy + _dy[_g] * _dist;
			// 速度按距离分配 → 四条边同时到达中心，方阵是等比缩小而不是变形
			_b.direction = point_direction(_b.x, _b.y, ring_cx, ring_cy);
			Anim_Create(_b,"speed",0,0,0,10,20+point_distance(_b.x,_b.y,x,y)/10);
		}
	}

	if(attack_time = 120){
		MoveEnemy(true);
		end_attack();
	}
}

attack_7 = function(){//闪电球
	live_name = "emitter_boss_disaster_wing_p2:attack_7";
	live;
	if(attack_time = 1){
		aa = 0;
		mark.SetSequence(seq_enemy_boss_large_og4_p2_attack_intro);
	}
	if(attack_time = 60){
		aa = !aa;
		var base_dir = 90;
		if(Player_IsEnabled()){
			var _pgp = Player_GetPos();
			base_dir = point_direction(x,y,_pgp[0],_pgp[1]);
		}
		for(var k=0;k<5;k+=1){
			var m = MakeEnemyBullet(x,y,bullet_enemy_disaster_wing_lightning_ball);
			m.direction = base_dir + k*72+aa*180;
			m.image_angle = m.direction - 90;
			m.speed = 10;
			m.duration = 200;
			with(m){
				track_time = 80+k*20;
				age = 0;
				custom_function = function(){
					age += 1;
					speed += 0.05;
					if(age <= track_time){
						var _pgp = Player_GetPos();
						target_angle = point_direction(x,y,_pgp[0],_pgp[1]);
						direction += angle_difference(target_angle,direction)/10;
						image_angle = direction - 90;
					}
					if(age >= track_time){
						destroy_type = 0;
						instance_destroy();
					}
				}
			}
		}
	}
	if(attack_time = 240){
		mark.SetIdle();
		end_attack();
	}
}

attack_8 = function(){//摆动散射加闪电球
	live_name = "emitter_boss_disaster_wing_p2:attack_8";
	live;
	if(attack_time = 1){
		MoveEnemy(false);
		mark.SetSequence(seq_enemy_boss_large_og4_p2_attack_intro);
		var _tx = room_width/2;
		var _ty = room_height*0.2;
		Anim_Destroy(mark,"x");
		Anim_Destroy(mark,"y");
		Anim_Create(mark,"x",ANIM_TWEEN.LINEAR,ANIM_EASE.IN,mark.x,_tx-mark.x,40);
		Anim_Create(mark,"y",ANIM_TWEEN.LINEAR,ANIM_EASE.IN,mark.y,_ty-mark.y,40);
		During(60,600,10,function(idx){
			dd = -90 + sin(idx/3)*30;
			for(i=0;i<8;i+=1){
				blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
				blt.direction = dd+(i-3.5)*30;
				blt.speed = 10;
			}
		});
	}

	// ================= 暗黑环：120 帧起每 120 帧一波，500 帧后不再开新波 =================
	var _dk_start  = 120;    // 第一波
	var _dk_every  = 120;    // 间隔
	var _dk_end    = 500;    // 最后一波不晚于这一帧
	var _dk_radius = 100;    // 环半径
	var _dk_build  = 50;     // 生成耗时（帧）
	var _dk_speed  = 8;      // 收缩速度 px/帧
	var _dk_hold   = 12;     // 100 / 8 = 12.5，缩到中心所需帧数
	var _dk_gap    = max(1, floor(_dk_build / 10));   // 10 步走完一圈，步间隔自适应

	// 1) 波次调度交给 During：_idx 就是波次序号（0 起），不用再反算
	if(attack_time = 1){
		dk_t0  = -9999;
		dk_orb = false;
		During(_dk_start, _dk_end + 1, _dk_every, function(_idx, _t){
			dk_t0  = _t;                                  // 用 _t 而不是 attack_time：回调里 attack_time 还差一帧
			dk_orb = false;
			dk_cx  = HashRange((_idx + 1)*7 + 6, 100, 620);
			dk_cy  = HashRange((_idx + 1)*28 + 7, 340, 940);
		});
	}

	// 2) 生成：10 步 x 3 个 120° 扇区 = 30 发，每步 12°
	//    收缩时机和消失时机都按「距离这一波开始过了多少帧」算进 Anim / duration，
	//    所以不需要列表去遍历，也没有单独的「收缩帧」判断
	if(attack_time - dk_t0 >= 0 && attack_time - dk_t0 < _dk_build && (attack_time - dk_t0) mod _dk_gap = 0){
		var _el   = attack_time - dk_t0;                  // 本波已过帧数
		var _left = _dk_build - _el - 1;                  // 距离统一收缩还有几帧
		for(var _dk_g = 0; _dk_g < 3; _dk_g += 1){
			var _dk_ang = _dk_g*120 + (_el div _dk_gap)*12;
			var _dk_b = MakeEnemyBullet(dk_cx + lengthdir_x(_dk_radius, _dk_ang),
			                            dk_cy + lengthdir_y(_dk_radius, _dk_ang),
			                            bullet_enemy_normal, spr_bullet_enemy_darkgreen);
			_dk_b.direction = point_direction(_dk_b.x, _dk_b.y, dk_cx, dk_cy);   // 朝中心
			_dk_b.speed = 0;
			_dk_b.duration = _dk_build + _dk_hold - _el;    // 收缩到位那一帧自动消失（基类会置 destroy_type 3）
			Anim_Create(_dk_b, "speed", 0, 0, 0, _dk_speed, 1, _left);           // 到点瞬间赋值
		}
	}

	// 3) 缩到中心：在这一点生成追踪闪电球
	if(attack_time - dk_t0 = _dk_build + _dk_hold && !dk_orb){
		dk_orb = true;
		var _dk_m = MakeEnemyBullet(dk_cx, dk_cy, bullet_enemy_disaster_wing_lightning_ball);
		_dk_m.direction = -90;
		_dk_m.image_angle = _dk_m.direction - 90;
		_dk_m.speed = 8;
		_dk_m.duration = 120;
		with(_dk_m){
			track_time = 80;
			age = 0;
			custom_function = function(){
				age += 1;
				if(age <= track_time){
					var _p = Player_GetPos();
					target_angle = point_direction(x,y,_p[0],_p[1]);
					direction += angle_difference(target_angle,direction)/10;
					image_angle = direction - 90;
				}
				else{
					destroy_type = 0;
					instance_destroy();
				}
			}
		}
	}

	if(attack_time = 600){
		MoveEnemy(true);
		end_attack();
	}
}

var ae = create_attack(999,attack_empty_60,40);
var a0 = create_attack(0,attack_0,30);
var a1 = create_attack(1,attack_1,40);
var a2 = create_attack(2,attack_2,20);
var a3 = create_attack(3,attack_3,40);
var a4 = create_attack(4,attack_4,20);
var a5 = create_attack(5,attack_5,200);
var a6 = create_attack(6,attack_6,110);
var a7 = create_attack(7,attack_7,170);
var a8 = create_attack(8,attack_8,30,0.7);

fixed_sequence = [ae,a7,a2,a0,a6,a4,a8,a1,a3,a5];
random_pool = [a0,a1,a2,a3,a4,a5,a6,a7,a8]

//fixed_sequence = [ae,a6,a8];