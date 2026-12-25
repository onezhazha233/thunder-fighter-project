live;
// 统一销毁入口: 只在图层/序列确实存在时销毁, 避免重复 layer_destroy 报 "layer not found in current room"
if(ll != -1){
	if(layer_exists(ll)){
		if(bullet_sequence != -1){
			if(layer_sequence_exists(ll,bullet_sequence)){
				layer_sequence_destroy(bullet_sequence);
			}
		}
		layer_destroy(ll);
	}
}
ll = -1;
bullet_sequence = -1;