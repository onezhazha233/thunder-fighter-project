live;
event_inherited();

up = 80
down = 80
left = 150
right = 150

pre_mode = ENEMY_PRE_MODE.SEQUENCE
idle_mode = ENEMY_IDLE_MODE.SEQUENCE

pre_sequence = seq_enemy_boss_large_2_p1_idle
idle_sequence = seq_enemy_boss_large_2_p1_idle
auto_idle_sequence = [seq_enemy_boss_large_2_p1_attack_0,seq_enemy_boss_large_2_p1_attack_1_outro,seq_enemy_boss_large_2_p1_attack_2_outro]

explosion = effect_explosion_big

bgm = bgm_boss_large

hp_max = 1500*Flag_Get(FLAG_SETTINGS,"boss_hp_ratio")
hp = 1

Anim_Create(id,"hp",0,0,hp,hp_max-hp,40)

x = 360
y = -500

y_target = 350

bullet_emitter = emitter_boss_red_wolf_p1

items = [[[battle_item_quantum_shield,battle_item_weapon_upgrade],1]]
value = 1000