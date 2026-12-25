time += 1
if(Player_IsBreaktime())exit;
for(i=0;i<array_length(damage_time);i+=1){
	if(time = damage_time[i]){
		with(enemy_agent){
			TakeDamage(GetBombDamage());
		}
	}
}

if(time < clear_time){
	with(bullet_enemy){
		if(inv_block = false){
			destroy_type = 1;
			instance_destroy();
		}
	}
}

if(layer_sequence_is_finished(seq)||!layer_sequence_exists(layer_bomb,seq)){
	layer_destroy(layer_bomb);
	instance_destroy();
}