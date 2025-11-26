//draw_set_halign(fa_left);
//draw_text(0,0,"rotation_wheel: " + string(normalise_angle(rotation_wheel)));
//draw_text(0,40,"rotation_gauge: " + string(rotation_gauge));
//draw_text(0,80,"rotation_speed: " + string(rotation_speed));

//draw_set_halign(fa_center);
//if (target_index != -1){
//	draw_text(GUI_W/2, 20, string(target_index) + " | num: " + string(numbers[target_index]))
//}

draw_set_font(fnt_numbers);
var _nums_per_row = 5;
var _w_per_num = 120;
var _margin = 80;
var _start_x = GUI_W - ((_w_per_num * _nums_per_row) + _margin);
var _x = _start_x;
var _y = _margin;


for (var i = 0; i < array_length(numbers); i ++){
	
	draw_set_halign(fa_right);
	
	if (i == target_index){
		draw_set_color(c_lime);
		draw_set_font(fnt_target_number);
	}else{
		draw_set_color(c_white);
		draw_set_font(fnt_numbers);
	}

	draw_text(_x, _y, "[" + string(numbers[i]) + "]")	
	
	_x += _w_per_num;
	
	if (i > 0 && i mod 5 == 0){
		_x = _start_x;
		_y += 60;
	}
}