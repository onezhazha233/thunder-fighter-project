live;
if(wave_effect = true){
	wave_image += 0.3;
	wave_image = wave_image mod 4;
	wave_offset += 11.6;
	if(wave_offset > 188-40)wave_offset -= 188;
	var w = sprite_get_width(sprite_wave)*3;
	var h = sprite_get_height(sprite_wave);
	var w_px = max(1, ceil(abs(w)));
	var h_px = max(1, ceil(abs(h)));
	if(w_px > 0){
	    if (!variable_global_exists("draw_laser_surf")) {
	        global.draw_laser_surf = -1;
	        global.draw_laser_surf_w = 0;
	    }
	    if (!surface_exists(global.draw_laser_surf) || global.draw_laser_surf_w < w_px) {
	        if (surface_exists(global.draw_laser_surf)) surface_free(global.draw_laser_surf);
	        global.draw_laser_surf = surface_create(w_px, 1500);
	        global.draw_laser_surf_w = w_px;
	    }
		surface_set_target(global.draw_laser_surf);
		draw_clear_alpha(0,0);
		// 往表面里画时: RGB 用 (src_alpha, inv_src_alpha) 正常预乘累加,
		// alpha 通道用 (one, inv_src_alpha) 累加 (a_out = a + dst*(1-a))。
		// 若用默认 bm_normal, alpha 通道也会乘一次 src_alpha (a 变成 a²), 叠回屏幕再乘一次 alpha 后边缘发暗。
		gpu_set_blendmode_ext_sepalpha(bm_src_alpha, bm_inv_src_alpha, bm_one, bm_inv_src_alpha);
		var count = (1500 div h_px + 1);
		// 两遍绘制: 先画完所有块的 lightning, 再单独画所有块的 wave。
		// 不能放在同一个循环里:闪电高 258px > 块周期 188px, 第 i+1 块的闪电要等下一次迭代才画,
		// 会覆写第 i 块 wave 的像素带, 导致 wave 看起来压在 lightning 下面。
		for(var i=-1;i<count;i+=1){
			wys = 1;
			wo = 0;
			if(i = 1){
				wys = 0.5;
				wo = 30;
			}
			if(i>0)draw_sprite_ext(sprite_lightning,4-wave_image,w/2+30*wave_xscale,h*i-60,-wave_xscale,1,180,-1,1);
			draw_sprite_ext(sprite_lightning,4-wave_image,w/2-30*wave_xscale,h*i-150+wo,wave_xscale,wys,180,-1,1);
		}
		for(i=-1;i<count;i+=1){
			al = 1;
			xs = 1;
			ys = 1;
			if(i = 0){
				if(wave_offset > 20){
					al = min(1,(wave_offset)/188*3);
					xs = min(1,(wave_offset)/188*2.5);
					ys = min(1,(wave_offset)/188*2.5);
				}
				else{
					al = 0;
					xs = 0;
					ys = 0
				}
			}
			draw_sprite_ext(sprite_wave,0,w/2,h*i+wave_offset,wave_xscale*xs,ys,180,-1,al);
		}
		surface_reset_target();
		// 表面里存的是预乘 alpha 的颜色, 叠回屏幕必须用 (one, inv_src_alpha),
		// 否则默认 bm_normal 会把 RGB 再乘一次表面 alpha, 半透明边缘变暗变透。
		gpu_set_blendmode_ext(bm_one, bm_inv_src_alpha);
		draw_surface_general(global.draw_laser_surf,0,0,w,length,x+lengthdir_x(w/2,image_angle-90),y+lengthdir_y(w/2,image_angle-90),1,1,image_angle+90,-1,-1,-1,-1,image_alpha);
		gpu_set_blendmode(bm_normal);
	}
}