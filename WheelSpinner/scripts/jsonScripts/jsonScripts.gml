function get_decel_speed(_is_exciting){
	//return _is_exciting? random_range(0.0095, 0.0096) : 0.00971;	
	return _is_exciting? 0.0095 : 0.00971;
}

function get_target_index(_number){
	return array_get_index(numbers, _number)
}

function get_json_data(){
	var _filename = "json.txt";

    if (!file_exists(_filename)) {
        show_debug_message("json_load_as_string: file not found: " + _filename);
        return "";
    }

    var _file = file_text_open_read(_filename);

    var _str = file_text_read_string(_file);

    file_text_close(_file);
	
	var _json = json_parse(_str);
	show_debug_message("_json: " + string(_json))

    return _json;
}