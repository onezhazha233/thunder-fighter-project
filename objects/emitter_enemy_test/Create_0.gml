event_inherited();

attack_0 = function(){//水蓝
	if(attack_time = 1){
		aa = 0;
		ea = 0;
		rot = 1.5;
		a0d = 630;
		for(i=0;i<20;i+=1){
			for(j=0;j<30;j+=1){
				ix = -1100+i*150;
				iy = -1000+j*150;
				if!(point_in_rectangle(mouse_x,mouse_y,ix-75,iy-75,ix+75,iy+75)){
					bb[i][j] = MakeEnemyBullet(ix,iy,bullet_enemy_normal);
					bb[i][j].sprite_index = spr_pixel2x;
					bb[i][j].image_xscale = 70;
					bb[i][j].image_yscale = 10;
					bb[i][j].image_alpha = 0;
					bb[i][j].direction = -90;
					bb[i][j].speed = 3;
					bb[i][j].mask_index = -1;
					bb[i][j].auto_destroy = false;
				}
				else{
					ei = i;
					ej = j;
				}
				Anim_Create(id,"aa",0,0,0,1,40);
			}
		}
		
	}
	if(attack_time > 1){
		if(bb[0][0].x > -1100+600){
			for(i=0;i<20;i+=1){
				for(j=0;j<30;j+=1){
					if(instance_exists(bb[i][j]))bb[i][j].x -= 600;
				}
			}
		}
		if(bb[0][0].y > -1000+600){
			for(i=0;i<20;i+=1){
				for(j=0;j<30;j+=1){
					if(instance_exists(bb[i][j]))bb[i][j].y -= 600;
				}
			}
		}
		if(bb[0][0].x < -1100-600){
			for(i=0;i<20;i+=1){
				for(j=0;j<30;j+=1){
					if(instance_exists(bb[i][j]))bb[i][j].x += 600;
				}
			}
		}
		if(bb[0][0].y < -1100-600){
			for(i=0;i<20;i+=1){
				for(j=0;j<30;j+=1){
					if(instance_exists(bb[i][j]))bb[i][j].y += 600;
				}
			}
		}
		for(i=0;i<20;i+=1){
			for(j=0;j<30;j+=1){
				if(instance_exists(bb[i][j]))bb[i][j].image_angle -= rot;
				if(instance_exists(bb[i][j]))dist = point_distance(bb[i][j].x,bb[i][j].y,mouse_x,mouse_y);
				ba = 1;
				if(dist < 200)ba = 1;
				if(dist >= 200&&dist < 300)ba = 1-(dist-200)/100;
				if(dist >= 300)ba = 0;
				if(instance_exists(bb[i][j])){
					bb[i][j].image_alpha = ba*aa;
					if(i = ei&&j = ej){
						bb[i][j].image_alpha =ba*aa*ea;
					}
				}
			}
		}
	}
	if(attack_time = 40){
		for(i=0;i<20;i+=1){
			for(j=0;j<30;j+=1){
				with(bb[i][j])mask_index = sprite_index;
			}
		}
	}
	if(attack_time mod 120 = 0&&attack_time<a0d-90){
		if(!instance_exists(bb[ei][ej])){
			bb[ei][ej] = MakeEnemyBullet(bb[ei-1][ej].x+150,bb[ei-1][ej].y,bullet_enemy_normal);
			bb[ei][ej].sprite_index = spr_pixel2x;
			bb[ei][ej].image_xscale = 70;
			bb[ei][ej].image_yscale = 10;
			bb[ei][ej].image_alpha = 0;
			bb[ei][ej].speed = 3;
			bb[ei][ej].direction = bb[0][0].direction;
			bb[ei][ej].auto_destroy = false;
			Anim_Create(id,"ea",0,0,0,1,40);
		}
		rdm = 45*(sign(sin(attack_time*159)*753));
		for(i=0;i<20;i+=1){
			for(j=0;j<30;j+=1){
				if(instance_exists(bb[i][j]))Anim_Create(bb[i][j],"direction",0,0,bb[i][j].direction,rdm,80);
			}
		}
	}
	if(attack_time = a0d-90){
		for(i=0;i<20;i+=1){
			for(j=0;j<30;j+=1){
				bb[i][j].mask_index = -1;
				Anim_Create(bb[i][j],"speed",0,0,bb[i][j].speed,-bb[i][j].speed,60);
				Anim_Create(id,"rot",0,0,rot,-rot,60);
				Anim_Create(id,"aa",0,0,1,-1,60,30);
			}
		}
	}
	if(attack_time = a0d){
		for(i=0;i<20;i+=1){
			for(j=0;j<30;j+=1){
				if(instance_exists(bb[i][j])){
					bb[i][j].destroy_type = 3;
					instance_destroy(bb[i][j]);
				}
			}
		}
		end_attack();
	}
}
	
attack_1 = function(){//向上反弹的圆散射
	live_name = "emitter_enemy_test:attack_1";
	live;
	if(attack_time = 1){
		dd = 0;
		Anim_Create(id,"dd",0,0,0,720,40);
		Anim_Create(id,"dd",0,0,720,-720,40,40);
	}
	if(attack_time < 80){
		xx = x + lengthdir_x(dd/3,dd-90);
		yy = y + lengthdir_y(dd/3,dd-90);
		if(yy > 0){
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_normal);
			blt.image_xscale = 3;
			blt.image_yscale = 3;
			blt.image_alpha = 0;
			Anim_Create(blt,"image_xscale",ANIM_TWEEN.QUAD,ANIM_EASE.OUT,3,-1,20);
			Anim_Create(blt,"image_yscale",ANIM_TWEEN.QUAD,ANIM_EASE.OUT,3,-1,20);
			Anim_Create(blt,"image_alpha",0,0,0,1,20);
			blt.direction = point_direction(blt.x,blt.y,x,y)+sin(attack_time*75772+1358)*5;
			blt.speed = 0.5;
			Anim_Create(blt,"speed",0,0,blt.speed,12,40,60);
			with(blt){
				custom_function = function(){
					if(y < 0&&vspeed < 0){
						y = abs(y);
						vspeed = abs(vspeed);
					}
				}
			}
			xx = x + lengthdir_x(dd/3,-dd-90);
			yy = y + lengthdir_y(dd/3,-dd-90);
			blt = MakeEnemyBullet(xx,yy,bullet_enemy_normal);
			blt.image_xscale = 3;
			blt.image_yscale = 3;
			blt.image_alpha = 0;
			Anim_Create(blt,"image_xscale",ANIM_TWEEN.QUAD,ANIM_EASE.OUT,3,-1,20);
			Anim_Create(blt,"image_yscale",ANIM_TWEEN.QUAD,ANIM_EASE.OUT,3,-1,20);
			Anim_Create(blt,"image_alpha",0,0,0,1,20);
			blt.direction = point_direction(blt.x,blt.y,x,y)+cos(attack_time*951753+1358)*2;
			blt.speed = 0.5;
			Anim_Create(blt,"speed",0,0,blt.speed,12,40,60);
			with(blt){
				custom_function = function(){
					if(y < 0&&vspeed < 0){
						y = abs(y);
						vspeed = abs(vspeed);
					}
				}
			}
		}
	}
	if(attack_time = 200){
		end_attack();
	}
}
	
attack_2 = function(){//双延迟十字
	if(attack_time = 1){
		During(1,50,1,function(idx){
			for(i=0;i<4;i+=1){
				dd = 45+i*90+Hash01(idx*375+i)*30;
				blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
				blt.direction = dd;
				blt.speed = 6;
				Anim_Create(blt,"speed",0,0,blt.speed,-blt.speed,60-idx);
				Anim_Create(blt,"speed",0,0,0,-12,40+idx*4,60-idx);
				Anim_Create(blt,"direction",0,0,blt.direction+idx*6,120,60+idx,60-idx);
			}
		});
		During(20,70,1,function(idx){
			for(i=0;i<4;i+=1){
				dd = i*90+Hash01(idx*375+i)*30;
				blt = MakeEnemyBullet(x,y,bullet_enemy_normal,spr_bullet_enemy_darkgreen);
				blt.direction = dd;
				blt.speed = 6;
				Anim_Create(blt,"speed",0,0,blt.speed,-blt.speed,60-idx/2);
				Anim_Create(blt,"speed",0,0,0,-12,40+idx*4,60-idx/2);
				Anim_Create(blt,"direction",0,0,blt.direction,120+idx*3,40+idx,60-idx/2);
			}
		});
	}
	if(attack_time = 200){
		end_attack();
	}
}

attack_3 = function(){//双炮三连弧形弹墙
	if(attack_time == 1){
		// 保留视频开场，左右两炮在第 89、104、119 帧同步发射。
		Every(15,3,function(_wave){
			var _count = 10;
			var _spread = 70;
			var _step = _spread / (_count - 1);
			for(var _side = -1; _side <= 1; _side += 2){
				var _sx = x + _side * 118;
				// 偶数位是圆弹，奇数位是相邻圆弹之间的切向长条。
				for(var _i = 0; _i < 2 * _count - 1; _i++){
					var _bar = (_i mod 2 == 1);
					var _dir = 270 - _spread / 2 + _i * _step / 2;
					var _spr = _bar ? spr_bullet_enemy_normal_5 : spr_bullet_enemy_normal_0;
					var _blt = MakeEnemyBullet(_sx,y + 63,bullet_enemy_normal,_spr);
					_blt.direction = _dir;
					Anim_Create(_blt,"speed",ANIM_TWEEN.LINEAR,ANIM_EASE.IN,0,5.65,60);
					if(_bar){
						with(_blt){
							depth = DEPTH_BATTLE.BULLETS_ENEMY - 1;
							image_angle = direction; // 长条原图竖直
							image_xscale = 2;
							image_yscale = 2.2;
							bar_age = 0;
							collision_mask_type = -1; // 关闭精灵判定时跳过自定义碰撞
							custom_function = function(){
								bar_age++;
								if(bar_age < 54) return;
								// 每波独立计时，淡出 18 帧、留空 18 帧、淡入 18 帧、常亮 36 帧。
								var _phase = (bar_age - 54) mod 90;
								image_alpha = clamp(max(18 - _phase, _phase - 36) / 18, 0, 1);
								collision_mask_enabled = (image_alpha >= 0.5);
								inv_induction = !collision_mask_enabled;
							}
						}
					}
					else{
						_blt.image_xscale = 3;
						_blt.image_yscale = 3;
					}
				}
			}
		});
	}
	if(attack_time == 300){
		end_attack();
	}
}

var a0 = create_attack(0,attack_0,30);
var a1 = create_attack(0,attack_1,30);
var a2 = create_attack(0,attack_2,30);
var a3 = create_attack(0,attack_3,30);
//var a4 = create_attack(0,attack_4,30);

fixed_sequence = [a3];
//random_pool = [a1]//循环测试用
