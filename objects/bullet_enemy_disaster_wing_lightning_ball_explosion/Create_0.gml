live;
event_inherited();
collision_mask_enabled = false
collision_mask_type = 1
radius = 100
Anim_Create(id,"radius",0,0,100,100,10)
Anim_Create(id,"image_xscale",ANIM_TWEEN.QUAD,ANIM_EASE.OUT,1,1,5)
Anim_Create(id,"image_yscale",ANIM_TWEEN.QUAD,ANIM_EASE.OUT,1,1,5)
Anim_Create(id,"image_xscale",ANIM_TWEEN.QUAD,ANIM_EASE.IN,2.1,-0.1,5,5)
Anim_Create(id,"image_yscale",ANIM_TWEEN.QUAD,ANIM_EASE.IN,2.1,-0.1,5,5)

damage = 1*Flag_Get(FLAG_SETTINGS,"enemy_damage_ratio")

inv_damage = true
inv_block = true
collision_destroy = false

bullet_sequence = -1

alarm[1] = 90