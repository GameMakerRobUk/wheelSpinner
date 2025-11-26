countdown_number --;

if (countdown_number >= 1){
	alarm[0] = COUNTDOWN_FRAMES_PER_NUMBER;
}else{
	show_debug_message("spinning wheel")
	state = WHEEL_STATE.spinning;	
}