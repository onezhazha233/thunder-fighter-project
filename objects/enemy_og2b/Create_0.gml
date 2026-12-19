live;
event_inherited();

display_mode = ENEMY_DISPLAY_MODE.SEQUENCE

pre_mode = ENEMY_PRE_MODE.START_FRAME
idle_mode = ENEMY_IDLE_MODE.END_FRAME

pre_sequence = seq_enemy_minion_og2b_intro
intro_sequence = seq_enemy_minion_og2b_intro
idle_sequence = seq_enemy_minion_og2b_intro
flame_lower = seq_enemy_minion_og2b_flame

hp_max = 25
hp = 25

hpbar_yoffset = 80

explosion = effect_explosion_big

collision_type = COLLISION_TYPE.SPRITE
sprite_index = spr_enemy_minion_og2b_body

items = [[[battle_item_hp_recovery],1],[[battle_item_quantum_shield],1],[[battle_item_weapon_upgrade],1],[[battle_item_rampage],1],[[],12]]