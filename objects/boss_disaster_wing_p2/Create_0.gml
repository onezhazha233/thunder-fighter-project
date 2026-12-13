live;
event_inherited();

collision_type = COLLISION_TYPE.SPRITE
mask_index = spr_enemy_boss_large_og4_base

idle_mode = ENEMY_IDLE_MODE.SEQUENCE

pre_sequence = seq_enemy_boss_large_og4_p2_intro
intro_sequence = seq_enemy_boss_large_og4_p2_intro
idle_sequence = seq_enemy_boss_large_og4_p2_idle
flame_lower = seq_enemy_boss_large_og4_p2_flame_0
flame_upper = seq_enemy_boss_large_og4_p2_flame_1
die_sequence = seq_enemy_boss_large_og4_die

explosion = effect_explosion_boss

bgm = bgm_boss_large

hp_max = 1250*Flag_Get(FLAG_SETTINGS,"boss_hp_ratio")
hp = 1

Anim_Create(id,"hp",0,0,hp,hp_max-hp,40)

x = 360
y = -500

bullet_emitter = emitter_boss_disaster_wing_p2

items = []
value = 1000