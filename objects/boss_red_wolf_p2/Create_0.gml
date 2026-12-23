live;
event_inherited();

up = 80
down = 80
left = 150
right = 150

idle_mode = ENEMY_IDLE_MODE.SEQUENCE

pre_sequence = seq_enemy_boss_large_2_p2_intro
intro_sequence = seq_enemy_boss_large_2_p2_intro
idle_sequence = seq_enemy_boss_large_2_p2_idle
die_sequence = seq_enemy_boss_large_2_die
auto_idle_sequence = [seq_enemy_boss_large_2_p2_attack_0,seq_enemy_boss_large_2_p2_attack_1,seq_enemy_boss_large_2_p2_attack_2_outro,seq_enemy_boss_large_2_p2_attack_3_outro]

explosion = effect_explosion_boss

bgm = bgm_boss_large

hp_max = 1500*Flag_Get(FLAG_SETTINGS,"boss_hp_ratio")
hp = 1

Anim_Create(id,"hp",0,0,hp,hp_max-hp,40)

x = 360
y = -500

y_target = 350

bullet_emitter = emitter_boss_red_wolf_p2

items = []
value = 1000