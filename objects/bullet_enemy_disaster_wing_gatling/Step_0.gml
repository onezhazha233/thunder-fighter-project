live;
time += 1

if(time = 30){
	layer_sequence_destroy(scseq);
	scseq = layer_sequence_create(ll,x,y,seq_bullet_enemy_disaster_wing_gatling_idle);
}
if(time > 30+delay&&time < 30 + duration+delay&&time mod 4 = 0){
	hspd = 1.5;
	blt = MakeEnemyBullet(x+hspeed,y,bullet_enemy_disaster_wing_gatling_bullet);
	blt.image_angle = Hash01(time)*range-range/2;
	blt.direction = blt.image_angle-90;
	blt.speed = 20;
	
	ddd += 1;
}
if(time = 30 + duration+delay){
	speed = 0;
	layer_sequence_destroy(scseq);
	scseq = layer_sequence_create(ll,x,y,seq_bullet_enemy_disaster_wing_gatling_outro);
}
if(time = 70 + duration+delay){
	layer_sequence_destroy(scseq);
	destroy_type = 3;
	instance_destroy();
}