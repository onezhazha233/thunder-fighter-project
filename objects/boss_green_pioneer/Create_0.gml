live;
event_inherited();

up = 70
down = 40
left = 120
right = 120

idle_mode = ENEMY_IDLE_MODE.SEQUENCE

pre_sequence = seq_enemy_boss_mini_og4_intro
intro_sequence = seq_enemy_boss_mini_og4_intro
idle_sequence = seq_enemy_boss_mini_og4_idle
flame_lower = seq_enemy_boss_mini_og4_flame
die_sequence = seq_enemy_boss_mini_og4_die

explosion = effect_explosion_big

hp_max = 1500*Flag_Get(FLAG_SETTINGS,"boss_hp_ratio")
hp = 1

Anim_Create(id,"hp",0,0,hp,hp_max-hp,40)

x = 360
y = -500

y_target = 400

bullet_emitter = emitter_enemy

items = []