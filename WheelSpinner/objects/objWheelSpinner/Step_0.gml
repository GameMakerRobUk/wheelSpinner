switch state{
	
	case WHEEL_STATE.idle :{
		if (keyboard_check_pressed(vk_space) || mouse_check_button_pressed(mb_left)){
			spin_the_wheel();	
		}
	}; break;
	case WHEEL_STATE.spinning :{
		rotation_wheel += rotation_speed;
		rotation_so_far -= rotation_speed;
		
		if (spins == spins_wanted){
			if (extra_steps > 0){
				show_debug_message("extra_steps: " + string(extra_steps))
				extra_steps --;
			}else{
				state = WHEEL_STATE.finishing;
			}
		}

		if (rotation_so_far >= 360){
			rotation_so_far = 0;
			if (spins < spins_wanted){
				spins ++;
				show_debug_message("spin complete")
			}
	
			//if (spins >= spins_wanted && extra_steps <= 0){
			//	show_debug_message("spins wanted found")
			//	state = WHEEL_STATE.finishing;
			//}
		}
	}; break;
	case WHEEL_STATE.finishing :{
		rotation_wheel += rotation_speed;
		//show_debug_message("rotation_speed: " + string(rotation_speed));
		if (rotation_speed < 0){
			//show_debug_message("rotation_speed + 0.1: " + string(rotation_speed + 0.1))
			rotation_speed = clamp(rotation_speed + 0.01, rotation_speed_base, 0);	
		}else{
			state = WHEEL_STATE.idle;	
		}
	}; break;
}

rotation_wheel += ((keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left)) * rotation_speed_base);

//rotation = 0;


//rotation_wheel += keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left);
//rotation_gauge += keyboard_check_pressed(vk_up) - keyboard_check_pressed(vk_down);