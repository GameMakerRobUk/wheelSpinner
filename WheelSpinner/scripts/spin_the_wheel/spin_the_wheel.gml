function spin_the_wheel(_target_index = 0){ // Default target to 0 if none provided
    // Ensure the wheel has a 'current_index' variable initialized in the create event (e.g., current_index = 0;)
    //var _current_index = 0; // You need a way to track this accurately, maybe based on rotation_wheel % 360 at start
    // For simplicity here, let's assume 'current_index' is managed globally or within the object state before the spin starts.

    // Calculate how many positions the wheel needs to move beyond full spins to reach the target index.
    // If we are at index A and want to go to index B, the difference is B - A positions.
    // If the wheel spins clockwise (negative rotation speed), we adjust the difference.

    var _index_diff = 16 + ((_target_index - current_index + pin_count) mod pin_count);
    
    // Calculate the exact total *extra steps* needed to cover this index difference.
    // Use the exact calculation from the previous answer: Steps per position = (GAME_SPEED * 3) / pin_count
    extra_steps_needed = (_index_diff * (GAME_SPEED * 3) / pin_count);
	
	show_debug_message("index_diff: " + string(_index_diff) + " | estimated angle: " + string(_index_diff * (360/pin_count)))
    
    // Set up the spin parameters
    spins_wanted = irandom_range(1, 2); // Use 3 full spins minimum for drama
   // spins = 0;
    rotation_so_far = 0;
	steps_taken_in_spin_phase = 0;
    rotation_speed = rotation_speed_base; // e.g. -10 degrees per step at full speed
    state = WHEEL_STATE.spinning;//WHEEL_STATE.countdown;
 

    // Calculate total steps needed: (Full Spins * Steps per 360 degrees) + extra steps
    var steps_per_360 = (360 / abs(rotation_speed_base)); // This is (GAME_SPEED * 3)
    total_rotation_steps_needed = (spins_wanted * steps_per_360) + extra_steps_needed;

    current_index = _target_index;
    
    show_debug_message("Target Index: " + string(_target_index) + ", Extra Steps: " + string(extra_steps_needed));
}

