function get_target_index(){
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

    return array_get_index(numbers, _json.number);
}