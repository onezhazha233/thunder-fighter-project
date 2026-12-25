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
    draw_sprite_ext(spr_ui_bomb,el.is_pressed,el.abs_x+50,el.abs_y+50,0.9,0.9,0,-1,1);
}
bomb.AddEvent(UI_EVENT.CLICK,function(){
	if!(instance_exists(battle_loading_anim)||instance_exists(battle_ui_readygo)||instance_exists(battle_ui_victory)||Player_IsBreaktime()||global.bomb_cooldown>0){
		instance_create_depth(0,0,0,battle_bomb);
		global.bomb_cooldown = global.bomb_cooldown_time;
	}
})

main_ui.AddContent(pause)
main_ui.AddContent(bomb)