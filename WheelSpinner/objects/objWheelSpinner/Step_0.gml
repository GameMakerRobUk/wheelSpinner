switch state{
	
	case WHEEL_STATE.idle :{
		
		show_number = false;
		
		if (keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)){
			
			var _json = get_json_data();
			var _target_index = get_target_index(_json.number)
			rotation_decel = get_decel_speed(_json.is_exciting);
			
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
	        state = WHEEL_STATE.finishing;
	        steps_taken_in_spin_phase = 0; // Reset for next spin
	    }
		
	}; break;

	case WHEEL_STATE.finishing :{
		show_number = true;
		rotation_wheel += rotation_speed;

		if (rotation_speed < 0){
			
			//var _rotation_decel = 0.00971;//random_range(0.0095, 0.0096);
			rotation_speed = clamp(rotation_speed + rotation_decel, rotation_speed_base, 0);
			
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
			
			state = WHEEL_STATE.win_screen;
			
		}
	}; break;
	
	case WHEEL_STATE.win_screen :{
		
		show_number = true;
		
	} break;
}

with objPin{
	x = other.x + lengthdir_x(len, other.rotation_wheel + angle_start);	
	y = other.y + lengthdir_y(len, other.rotation_wheel + angle_start);	
}