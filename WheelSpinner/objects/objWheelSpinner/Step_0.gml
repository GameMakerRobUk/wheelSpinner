switch state{
	
	case WHEEL_STATE.idle :{
		show_number = false;
		if (keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)){
			//target_index = irandom(array_length(numbers) - 1);
			var _target_index = get_target_index()
			spin_the_wheel(_target_index);	
			initialise_countdown();
		}
	}; break;
	case WHEEL_STATE.countdown :{
		show_number = false;
	}; break;
	case WHEEL_STATE.spinning :{
		show_number = true;
	    rotation_wheel += rotation_speed;
    
	    // Track total steps taken during the spinning phase
	    steps_taken_in_spin_phase++;

	    // Transition to finishing state when total steps needed are met
	    if (steps_taken_in_spin_phase >= total_rotation_steps_needed){
	        show_debug_message("Target rotation reached. Starting deceleration.");
	        state = WHEEL_STATE.finishing;
	        steps_taken_in_spin_phase = 0; // Reset for next spin
	    }
	}; break;

	case WHEEL_STATE.finishing :{
		show_number = true;
		rotation_wheel += rotation_speed;
		//show_debug_message("rotation_speed: " + string(rotation_speed));
		if (rotation_speed < 0){
			//show_debug_message("rotation_speed + 0.1: " + string(rotation_speed + 0.1))
			rotation_speed = clamp(rotation_speed + random_range(0.0095, 0.0096), rotation_speed_base, 0);	
		}else{
			state = WHEEL_STATE.reverse;	
		}
	}; break;
	
	case WHEEL_STATE.reverse :{
		show_number = true;
		if (objGauge.image_angle > 0){
			var _angle = min(0.1, objGauge.image_angle);
			objGauge.image_angle -= _angle;
			rotation_wheel += _angle;
		}else{
			state = WHEEL_STATE.idle;
		}
	}; break;
}

with objPin{
	x = other.x + lengthdir_x(len, other.rotation_wheel + angle_start);	
	y = other.y + lengthdir_y(len, other.rotation_wheel + angle_start);	
}

//rotation_wheel += ((keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left)) * rotation_speed_base);

//rotation = 0;


//rotation_wheel += keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left);
//rotation_gauge += keyboard_check_pressed(vk_up) - keyboard_check_pressed(vk_down);

//objGauge.image_angle = clamp(objGauge.image_angle - 5, 0, 45);

//while (collision_point(objGauge.x, objGauge.y, objPin, true, false)!= noone){
//	objGauge.image_angle += 1; 	
//}