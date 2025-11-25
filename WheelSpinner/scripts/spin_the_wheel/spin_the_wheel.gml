function spin_the_wheel(_target_index = 15){
	spins_wanted = 1;//irandom_range(4, 6);
	spins = 0;
	rotation_so_far = 0;
	rotation_speed = rotation_speed_base;
	state = WHEEL_STATE.spinning;
	
	var _index_diff = 0;//_target_index - current_index;
	var _offset = 0;
	
	extra_steps = _offset + (((GAME_SPEED * 3) / pin_count) * _index_diff);
	show_debug_message("extra_steps: " + string(extra_steps))
	
	//update current_index for next spin
	current_index = _target_index;
}