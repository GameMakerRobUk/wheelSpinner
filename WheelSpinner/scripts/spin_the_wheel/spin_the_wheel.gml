function spin_the_wheel(){
	spins_wanted = 1;//irandom_range(4, 6);
	spins = 0;
	rotation_so_far = 0;
	rotation_speed = rotation_speed_base;
	state = WHEEL_STATE.spinning;
}