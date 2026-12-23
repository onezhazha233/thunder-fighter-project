live;
event_inherited();

SetMoveInfo = function(){
	move_range = [200,300,720-200,400];
	move_distance = [120,170];
	move_duration = [60,100];
	move_interval = [20,30];
}

SetIdle = function(){
	if(layer_sequence_get_sequence(enemy_sequence) = sequence_get(seq_enemy_boss_large_2_p1_attack_1_intro)||layer_sequence_get_sequence(enemy_sequence) = sequence_get(seq_enemy_boss_large_2_p1_attack_1)){
		SetSequence(seq_enemy_boss_large_2_p1_attack_1_outro);
	}
	else if(layer_sequence_get_sequence(enemy_sequence) = sequence_get(seq_enemy_boss_large_2_p1_attack_2_intro)){
		SetSequence(seq_enemy_boss_large_2_p1_attack_2_outro);
	}
	else if!(layer_sequence_get_sequence(enemy_sequence) = sequence_get(seq_enemy_boss_large_2_p1_attack_1_outro)||layer_sequence_get_sequence(enemy_sequence) = sequence_get(seq_enemy_boss_large_2_p1_attack_2_outro)){
		SetState(ENEMY_STATE.IDLE);
	}
}