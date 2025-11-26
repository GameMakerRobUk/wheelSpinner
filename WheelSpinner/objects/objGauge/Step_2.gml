//image_angle = objWheelSpinner.rotation_gauge;

image_angle = clamp(image_angle - 5, 0, 45);

while (place_meeting(x, y, objPin)){
	image_angle += 1; 	
}