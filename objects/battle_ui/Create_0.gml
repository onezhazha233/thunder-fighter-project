live;
depth = DEPTH_BATTLE.UI

hp_red_time = 0

boss_hpbar_enabled = false
boss_hpbar_phase = 0
boss_hpbar_lv = 0
boss_hpbar_lv_spr_enabled = false
boss_hpbar_lv_spr_img = 0
boss_hpbar_state = ENEMY_STATE.PRE
boss_hpbar_name = "boss"
boss_hpbar_hp = 10
boss_hpbar_hp_max = 10

buff_list = ds_list_create()

main_ui = new UIBase(0,0,room_width,room_height)

pause = new UIBase(0,20,110,40)
pause.AddEvent(UI_EVENT.CLICK,function(){
	if!(instance_exists(battle_loading_anim)||instance_exists(battle_ui_readygo)||instance_exists(battle_ui_victory)){
		Game_Pause();
		SFX_Play(snd_touch);
	}
})

bomb = new UIBase(80-50,1100-50,100,100)
bomb.draw = function(el){
	var _cx = el.abs_x+50;
	var _cy = el.abs_y+50;
	if(global.bomb_cooldown <= 0){
		draw_sprite_ext(spr_ui_bomb,el.is_pressed,_cx,_cy,0.9,0.9,0,-1,1);
	}
	else{
		p = clamp(global.bomb_cooldown/global.bomb_cooldown_time,0,1);
		// 冷却中: 先按原版做法把整张图标乘暗(只压暗贴图自身, 不盖纯色圆 → 暗度/边缘/光晕与原版一致, 无圆形半径误差)
		draw_sprite_ext(spr_ui_bomb,0,_cx,_cy,0.9,0.9,0,make_colour_rgb(80,80,80),1);
		// 已恢复部分 (1-p)*360°: 用同一张精灵纹理按扇形重画(原色), 不画圆。
		// 注意: draw_vertex_texture_colour 的 UV 是「相对该精灵帧左上角」的 0..1 归一化坐标,
		// 不是 sprite_get_uvs 返回的整张纹理页 UV —— 传页 UV 会采样到页面别处(页底部蓝色像素)→ 扇形底色发蓝。
		// 屏幕顺时针 θ(12点=0) → lengthdir 角度 90-θ; 扇形顶点截到精灵矩形内, 避免采到相邻精灵。
		var _sw = (1-p)*360;
		if(_sw > 0.001){
			var _tex = sprite_get_texture(spr_ui_bomb,0);
			var _ox = sprite_get_xoffset(spr_ui_bomb);
			var _oy = sprite_get_yoffset(spr_ui_bomb);
			var _iw = sprite_get_width(spr_ui_bomb);
			var _ih = sprite_get_height(spr_ui_bomb);
			var _left = _cx-_ox*0.9;
			var _top = _cy-_oy*0.9;
			var _pw = _iw*0.9;
			var _ph = _ih*0.9;
			var _r = 60;
			var _seg = max(1,ceil(_sw/5));
			draw_primitive_begin_texture(pr_trianglefan,_tex);
			draw_vertex_texture_colour(_cx,_cy,_ox/_iw,_oy/_ih,c_white,1);
			for(var _i=0;_i<=_seg;_i+=1){
				var _ang = 90-_sw*_i/_seg;
				var _px = clamp(_cx+lengthdir_x(_r,_ang),_left,_left+_pw);
				var _py = clamp(_cy+lengthdir_y(_r,_ang),_top,_top+_ph);
				draw_vertex_texture_colour(_px,_py,(_px-_left)/_pw,(_py-_top)/_ph,c_white,1);
			}
			draw_primitive_end();
		}
		draw_set_font(Lang_GetFont("zpix"));
		cd = global.bomb_cooldown div 60;
		xx = el.abs_x+50;
		yy = el.abs_y+50-3;
		draw_set_halign(fa_center);
		draw_set_valign(fa_middle)
		for(i=0;i<4;i+=1){
			draw_text_transformed_color(xx+lengthdir_x(1,i*90),yy+lengthdir_y(1,i*90),cd,1.8,1.8,0,0,0,0,0,1);
		}
		draw_text_transformed_color(xx,yy,cd,1.8,1.8,0,-1,-1,-1,-1,1);
		draw_set_halign(fa_left);
		draw_set_valign(fa_top);
	}
}
bomb.AddEvent(UI_EVENT.CLICK,function(){
	if!(instance_exists(battle_loading_anim)||instance_exists(battle_ui_readygo)||instance_exists(battle_ui_victory)||Player_IsBreaktime()||global.bomb_cooldown>0){
		instance_create_depth(0,0,0,battle_bomb);
		global.bomb_cooldown = global.bomb_cooldown_time;
	}
})

main_ui.AddContent(pause)
main_ui.AddContent(bomb)