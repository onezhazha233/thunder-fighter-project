live;
if(enabled = true){
	if(!layer_sequence_exists(ll,bullet_sequence)){
		instance_destroy();
	}
	else if(layer_sequence_is_finished(bullet_sequence)){
		// 播放结束: 统一交给 CleanUp 销毁图层与序列, 这里不再重复销毁
		instance_destroy();
	}
}