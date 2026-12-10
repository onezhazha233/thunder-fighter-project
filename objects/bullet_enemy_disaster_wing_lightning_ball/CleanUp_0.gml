live;
if(layer_sequence_exists(global.layer_bullets_enemy,bullet_sequence)){
	layer_sequence_destroy(bullet_sequence);
}

switch(destroy_type){
	case 0:
	case 1:
	case 2:
		a = MakeEnemyBullet(x,y,bullet_enemy_disaster_wing_lightning_ball_explosion);
		a.image_angle = random(360);
		break;
	case 4:
		a = instance_create_depth(x,y,DEPTH_BATTLE.INSTANCES_UPPER,effect_explosion_small);
		a.image_xscale = scale_x;
		a.image_yscale = scale_y;
		break;
}