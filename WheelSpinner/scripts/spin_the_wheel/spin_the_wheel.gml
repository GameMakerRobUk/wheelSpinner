function spin_the_wheel(_target_index = 0){

    var _index_diff = 16 + ((_target_index - current_index + pin_count) mod pin_count);
    
    // Calculate the exact total *extra steps* needed to cover this index difference.
    // Use the exact calculation from the previous answer: Steps per position = (GAME_SPEED * 3) / pin_count
    extra_steps_needed = (_index_diff * (GAME_SPEED * 3) / pin_count);
	
	show_debug_message("index_diff: " + string(_index_diff) + " | estimated angle: " + string(_index_diff * (360/pin_count)))
    
    // Set up the spin parameters
    spins_wanted = irandom_range(1, 2);
    rotation_so_far = 0;
	steps_taken_in_spin_phase = 0;
    rotation_speed = rotation_speed_base;
    state = WHEEL_STATE.countdown;
	
	with objGauge{
		my_friction = 1.5;
	}

    // Calculate total steps needed: (Full Spins * Steps per 360 degrees) + extra steps
    var steps_per_360 = (360 / abs(rotation_speed_base)); // This is (GAME_SPEED * 3)
    total_rotation_steps_needed = (spins_wanted * steps_per_360) + extra_steps_needed;

    current_index = _target_index;
    
    show_debug_message("Target Index: " + string(_target_index) + ", Extra Steps: " + string(extra_steps_needed));
}

