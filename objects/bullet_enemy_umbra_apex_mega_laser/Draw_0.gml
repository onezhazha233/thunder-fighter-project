live;
time += 1
var _bm_prev = gpu_get_blendmode_ext_sepalpha(); // 调用前的混合模式, 结束时原样还原
surface_set_target(surf);
draw_clear_alpha(0,0);
// 往表面里画时: RGB 预乘累加, alpha 通道用 (one, inv_src_alpha) 正确累加 (a_out = a + dst*(1-a));
// 默认 bm_normal 会把 alpha 也乘一次 (a→a²), 半透明边缘叠回屏幕后会发暗
gpu_set_blendmode_ext_sepalpha(bm_src_alpha, bm_inv_src_alpha, bm_one, bm_inv_src_alpha);
draw_sprite_ext(sprite_laser_start,0,sprite_get_width(sprite_laser_start)/2,0,laser_scale,-1,0,-1,1);
draw_sprite_ext(sprite_laser,0,sprite_get_width(sprite_laser_start)/2,sprite_get_height(sprite_laser_start)-10,laser_scale,-1500,0,-1,1);
surface_reset_target();
gpu_set_blendmode_ext_sepalpha(_bm_prev);

if(laser_scale > 0){
	find = laser_find_width(x,y,image_angle,1500,laser_width,bullet_enemy_block,false,true);
	length = 1500;
	if(array_length(find) > 0){
		length = find[0][1];
		if(time mod 5 = 0){
			find[0][0].OnBlock();
		}
	}
	// 表面里存的是预乘 alpha 的颜色, 叠回屏幕用 (one, dest): 普通调用→(one, inv_src_alpha), 加性调用→(one, one)
	gpu_set_blendmode_ext(bm_one, (_bm_prev[1] == bm_one) ? bm_one : bm_inv_src_alpha);
	draw_surface_general(surf,0,0,sprite_get_width(sprite_laser_start),length,x+lengthdir_x(sprite_get_width(sprite_laser_start)/2,image_angle+90),y+lengthdir_y(sprite_get_width(sprite_laser_start)/2,image_angle+90),1,-1,image_angle-90,-1,-1,-1,-1,image_alpha);
	gpu_set_blendmode_ext_sepalpha(_bm_prev);
	if(array_length(find) > 0){
		ex = x + lengthdir_x(length,image_angle);
		ey = y + lengthdir_y(length,image_angle);
		draw_sprite_ext(sprite_effect,0,ex,ey,laser_scale*choose(1,-1),laser_scale*image_xscale,choose(0,180)+image_angle+90,-1,image_alpha);
	}
	find_player = laser_find_width(x,y,image_angle,length,10,player,true,true);
	if(array_length(find_player) > 0){
		if(laser_scale > 0.2){
			if(Player_IsEnabled()){
				if(global.inv_hurt = 0&&global.inv_shield = 0){
					event_user(0);
					Player_CallHurtEvent();
				}
			}
		}
	}
}
