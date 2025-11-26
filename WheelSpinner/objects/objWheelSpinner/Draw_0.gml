draw_self();

draw_sprite_ext(sWheelGame_0, 0, x, y, 1, 1, rotation_wheel, c_white, 1);
//draw_sprite_ext(sJauge_0, 0, gauge_x, gauge_y, 1, 1, rotation_gauge, c_white, 1);
draw_sprite_ext(sWheelPins_0, 0, x, y, 1, 1, rotation_wheel, c_white, 1);

draw_sprite(sWheelNumberBg, 0, x, y);

if (state == WHEEL_STATE.countdown){
	draw_set_font(fnt_countdown);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_black);
	draw_text(x, y, string(countdown_number));
}

if (show_number){
	draw_set_font(fnt_countdown);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_black);
	var _current_number = wheel_get_current_number()
	draw_text(x, y, string(_current_number));
}