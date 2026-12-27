function Battle_Reset(){
	global.hp_max = 10;
	global.hp = 10;
	global.atk_plane = 1;
	global.atk_wingman = 1;
	global.atk_subweapon = 1;
	global.atk_bomb = 0.2;
	global.atk_plane_bonus = [];
	global.atk_wingman_bonus = [];
	global.atk_subweapon_bonus = [];
	global.atk_all_bonus = [];
	global.atk_bomb_bonus = [];
	global.inv_hurt = 0;
	global.inv_shield = 0;
	global.score = 0;
	global.breaktime = true;//为true时涉及倒计时的机制会暂停
	global.bomb_cooldown = 0;
}