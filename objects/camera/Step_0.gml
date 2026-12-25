live;
// 推进所有活跃抖动(可多条共存), 每个轴取当前偏移绝对值最大的一条输出(取最大, 不叠加)
var _shake_list = shake_list;
var _best_pos_x = 0;
var _best_pos_y = 0;
var _best_abs_x = -1;
var _best_abs_y = -1;
if(is_array(_shake_list)){
	for(var _k=array_length(_shake_list)-1;_k>=0;_k-=1){
		var _s = _shake_list[_k];
		// x 轴
		if(_s.x>0){
			if(_s.time_x>0){
				_s.time_x-=1;
			}else{
				if(!_s.random_x){
					if(_s.positive_x){
						_s.pos_x=_s.x;
					}else{
						_s.x-=_s.decrease_x;
						_s.pos_x=-_s.x;
					}
					_s.positive_x=!_s.positive_x;
				}else{
					_s.pos_x=random_range(-_s.x,_s.x);
					_s.x-=_s.decrease_x;
				}
				_s.time_x=_s.speed_x;
			}
		}else{
			_s.pos_x=0;
			_s.time_x=0;
			_s.positive_x=true;
		}
		// y 轴
		if(_s.y>0){
			if(_s.time_y>0){
				_s.time_y-=1;
			}else{
				if(!_s.random_y){
					if(_s.positive_y){
						_s.pos_y=_s.y;
					}else{
						_s.y-=_s.decrease_y;
						_s.pos_y=-_s.y;
					}
					_s.positive_y=!_s.positive_y;
				}else{
					_s.pos_y=random_range(-_s.y,_s.y);
					_s.y-=_s.decrease_y;
				}
				_s.time_y=_s.speed_y;
			}
		}else{
			_s.pos_y=0;
			_s.time_y=0;
			_s.positive_y=true;
		}
		// 取最大: 各轴独立比较当前偏移绝对值, 同值保留较新的一条(倒序遍历)
		var _ax=abs(_s.pos_x);
		if(_ax>_best_abs_x){
			_best_abs_x=_ax;
			_best_pos_x=_s.pos_x;
		}
		var _ay=abs(_s.pos_y);
		if(_ay>_best_abs_y){
			_best_abs_y=_ay;
			_best_pos_y=_s.pos_y;
		}
		// 两个轴都已耗尽且偏移归零 → 移除该条(幅值刚降到 ≤0 的那一拍尾值仍参与本帧, 与旧单抖动行为一致)
		if(_s.x<=0&&_s.y<=0&&_s.pos_x==0&&_s.pos_y==0){
			array_delete(_shake_list,_k,1);
		}
	}
}
_shake_pos_x=_best_pos_x;
_shake_pos_y=_best_pos_y;

var sizeX=width/scale_x;
var sizeY=height/scale_y;
if(instance_exists(target)){
	var top=limit_top;
	var bottom=limit_bottom;
	var left=limit_left;
	var right=limit_right;
	if(use_room_limit){
		top=0;
		left=0;
		right=room_width;
		bottom=room_height;
	}
	// Here x y are the center camera pos
	x=target.x;
	y=target.y;
	if(x+sizeX/2>right) x=right-sizeX/2;
	if(x-sizeX/2<left) x=left+sizeX/2;
	if(y+sizeY/2>bottom) y=bottom-sizeY/2;
	if(y-sizeY/2<top) y=top+sizeY/2;
	// To top left camera pos
	x-=sizeX/2;
	y-=sizeY/2;
}
camera_set_view_pos(_camera,floor(x+_shake_pos_x),floor(y+_shake_pos_y));
camera_set_view_size(_camera,sizeX,sizeY);
camera_set_view_angle(_camera,angle);
