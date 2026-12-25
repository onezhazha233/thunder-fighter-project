layer_bomb = layer_create(DEPTH_BATTLE.ITEM_EFFECTS)
seq = layer_sequence_create(layer_bomb,room_width/2,room_height/2,seq_battle_bomb)
SFX_Play(snd_battle_bomb)

time = 0
damage_time = [10,20,40]

clear_time = 70

Camera_Shake(30,30,,,1,1)