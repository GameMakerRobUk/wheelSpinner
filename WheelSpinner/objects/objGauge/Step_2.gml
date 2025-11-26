//image_angle = objWheelSpinner.rotation_gauge;

image_angle = clamp(image_angle - 5, 0, 45);

while (place_meeting(x, y, objPin)){
	var _closest_pin = instance_nearest(x, y, objPin);
	if (_closest_pin != my_pin){
		audio_play_sound(snd_aud_tick, 0, false);
	}
	my_pin = _closest_pin;
	image_angle += 1; 	
}