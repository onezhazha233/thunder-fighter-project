live;
draw_sprite(spr_ui_hpbar_player,0,camera._shake_pos_x+0,camera._shake_pos_y+0)
sco = floor(global.score)
for(i=1;i<string_length(sco)+1;i+=1){
	draw_sprite_ext(spr_ui_hpbar_score_number,real(string_char_at(sco,i)),camera._shake_pos_x+200+i*16,camera._shake_pos_y+4,0.8,0.8,0,-1,1);
}
if(global.hp <= global.hp_max*0.25){
	hp_red_time += 1;
	draw_sprite_part_ext(spr_ui_hpbar_player_red,0,0,0,sprite_get_width(spr_ui_hpbar_player_red),sprite_get_height(spr_ui_hpbar_player_red),camera._shake_pos_x+114,camera._shake_pos_y+30,1,1,-1,0.25-cos(hp_red_time/10)*0.25);
	draw_sprite_part_ext(spr_ui_hpbar_player_red,0,0,0,sprite_get_width(spr_ui_hpbar_player_red)*(global.hp/global.hp_max),sprite_get_height(spr_ui_hpbar_player_red),camera._shake_pos_x+114,camera._shake_pos_y+30,1,1,-1,1);
}
else{
	hp_red_time = 0;
	draw_sprite_part_ext(spr_ui_hpbar_player_yellow,0,0,0,sprite_get_width(spr_ui_hpbar_player_yellow)*(global.hp/global.hp_max),sprite_get_height(spr_ui_hpbar_player_yellow),camera._shake_pos_x+114,camera._shake_pos_y+30,1,1,-1,1);
}

if(boss_hpbar_enabled = true){
	draw_sprite_ext(spr_ui_hpbar_boss_name,0,camera._shake_pos_x+360-273-3,camera._shake_pos_y+104-5,1,1,0,-1,1);
	draw_set_font(Lang_GetFont("zpix"));
	draw_set_halign(fa_left);
	draw_set_valign(fa_bottom);
	var _sx0 = camera._shake_pos_x+360-273+7;
	var _sy0 = camera._shake_pos_y+104-5;
	var _sc = 0.8;
	if(boss_hpbar_lv_spr_enabled = true&&sprite_exists(boss_hpbar_lv)){
		var _cx = _sx0;
		draw_text_transformed(_cx,_sy0,"LV.",_sc,_sc,0);
		_cx += string_width("LV.")*_sc;
		var _sw = sprite_get_width(boss_hpbar_lv)*_sc;
		var _sh = sprite_get_height(boss_hpbar_lv)*_sc;
		var _col;
		if(boss_hpbar_state = ENEMY_STATE.PRE||boss_hpbar_state = ENEMY_STATE.INTRO){
			_col = c_white;
		}
		else{
			var _r = (boss_hpbar_hp_max > 0) ? clamp(boss_hpbar_hp/boss_hpbar_hp_max,0,1) : 1;
			_col = merge_color(c_red,c_white, _r);
		}
		draw_sprite_stretched_ext(boss_hpbar_lv,boss_hpbar_lv_spr_img,_cx,_sy0-_sh,_sw,_sh,_col,1);
		_cx += _sw;
		draw_text_transformed(_cx,_sy0,"  "+boss_hpbar_name,_sc,_sc,0);
	}
	else{
		draw_text_transformed(_sx0,_sy0,"LV."+string(boss_hpbar_lv)+"  "+boss_hpbar_name,_sc,_sc,0);
	}
	draw_set_valign(fa_top);
	draw_sprite_ext(spr_ui_hpbar_boss_bg,0,camera._shake_pos_x+360,camera._shake_pos_y+110-5,1,1,0,-1,1);
	for(i=0;i<boss_hpbar_phase+1;i+=1){
		if(i = boss_hpbar_phase){
			length = (boss_hpbar_hp/boss_hpbar_hp_max)*537;
		}
		else{
			length = 537;
		}
		length = clamp(length,0,537);
		draw_sprite_ext(spr_ui_hpbar_boss_bar,i,camera._shake_pos_x+360-273+5,camera._shake_pos_y+110-5,length,1,0,-1,1);
	}
}

// 按钮绘制补偿镜头抖动: HUD 手绘都用 camera._shake_pos_x/y 抵消 view 偏移; UI 树在 Draw 事件(view 空间)里
// 按屏幕绝对坐标绘制, 不补偿的话镜头抖时会随画面抖, 且与 ProcessInput(device_mouse_x_to_gui)的命中区错开。
// 临时把根节点挪到 shake 偏移处重算绝对坐标再画, 画完恢复(下一帧 Step 的 UpdatePosition 会按 x/y 复位 abs 再处理输入)。
var _ui_x = main_ui.x;
var _ui_y = main_ui.y;
main_ui.x = _ui_x + camera._shake_pos_x;
main_ui.y = _ui_y + camera._shake_pos_y;
main_ui.UpdatePosition();
main_ui.Draw();
main_ui.x = _ui_x;
main_ui.y = _ui_y;

var _ordered = [];
var _unordered = [];
for(var i=0;i<ds_list_size(buff_list);i+=1){
	var _b = buff_list[|i];
	if(variable_struct_exists(_b,"order")){
		array_push(_ordered,_b);
	}
	else{
		array_push(_unordered,_b);
	}
}
array_sort(_ordered,function(a,b){return a.order-b.order;});
for(var i=0;i<array_length(_unordered);i+=1){
	array_push(_ordered,_unordered[i]);
}
for(var i=0;i<array_length(_ordered);i+=1){
	_ordered[i].draw(55,160+i*80);
}