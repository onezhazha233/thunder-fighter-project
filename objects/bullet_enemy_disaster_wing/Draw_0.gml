live;
event_inherited();

ff += 1


draw_sprite_ext(spr_bullet_enemy_disaster_wing_bullet_flame,0,x,y-yscale*40,(sin(ff/2)*0.2+0.8),yscale*(-sin(ff/2)*0.2+0.8),image_angle,image_blend,image_alpha)
draw_sprite_ext(sprite_index,0,x,y,1,yscale,image_angle,image_blend,image_alpha)
draw_sprite_ext(spr_bullet_enemy_disaster_wing_bullet_flame,0,x,y-yscale*20,2,yscale,image_angle,image_blend,0.5)