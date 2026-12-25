///@arg shake_x
///@arg shake_y
///@arg shake_speed_x*
///@arg shake_speed_y*
///@arg shake_random_x*
///@arg shake_random_y*
///@arg shake_decrease_x*
///@arg shake_decrease_y*
///@description 追加一条相机抖动(可多条共存)。每条抖动各自推进, 最终偏移按轴取当前偏移绝对值最大的一条(取最大, 不叠加)。
function Camera_Shake() {
	var X=argument[0];
	var Y=argument[1];
	var SPEED_X=0;
	var SPEED_Y=0;
	var RANDOM_X=false;
	var RANDOM_Y=false;
	var DECREASE_X=1;
	var DECREASE_Y=1;
	if(argument_count>=3){
		SPEED_X=argument[2];
	}
	if(argument_count>=4){
		SPEED_Y=argument[3];
	}
	if(argument_count>=5){
		RANDOM_X=argument[4];
	}
	if(argument_count>=6){
		RANDOM_Y=argument[5];
	}
	if(argument_count>=7){
		DECREASE_X=argument[6];
	}
	if(argument_count>=8){
		DECREASE_Y=argument[7];
	}

	// 不再覆盖 camera 上的单套状态, 而是追加到活动抖动列表(持久化到 camera 实例)
	var _entry = {
		x: X,
		y: Y,
		speed_x: SPEED_X,
		speed_y: SPEED_Y,
		random_x: RANDOM_X,
		random_y: RANDOM_Y,
		decrease_x: DECREASE_X,
		decrease_y: DECREASE_Y,
		pos_x: 0,
		pos_y: 0,
		time_x: 0,
		time_y: 0,
		positive_x: true,
		positive_y: true
	};
	var _list = camera.shake_list;
	if (!is_array(_list)) {
		_list = [];
		camera.shake_list = _list;
	}
	array_push(_list, _entry);

	return true;
}
