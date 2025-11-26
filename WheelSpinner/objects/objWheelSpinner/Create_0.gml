#macro GAME_SPEED game_get_speed(gamespeed_fps)
#macro GUI_W display_get_gui_width()
#macro COUNTDOWN_FRAMES_PER_NUMBER 20

gauge_x = (x - sprite_get_xoffset(sprite_index)) + 421;
gauge_y = (y - sprite_get_yoffset(sprite_index)) + 28;

instance_create_depth(gauge_x, gauge_y, depth - 1, objGauge)

rotation_wheel = 0;
rotation_speed_base = -(360 / (GAME_SPEED * 3))
rotation_speed = 0;
rotation_so_far = 0;
current_index = 0;
countdown_number = 10;
show_number = false;


// Create Event Additions
total_rotation_steps_needed = 0;
extra_steps_needed = 0;
current_index = 0; // Initialize current index
pin_count = 37;
target_index = -1;

enum WHEEL_STATE {idle, countdown, spinning, finishing, reverse}

state = WHEEL_STATE.idle;

numbers = [
    0, 26, 3, 35, 12, 28, 7, 29, 18, 22, 9, 31, 14, 20, 1, 33, 16,
    24, 5, 10, 23, 8, 30, 11, 36, 13, 27, 6, 34, 17, 25, 2, 21,
    4, 19, 15, 32
];

//Create json file (for testing only)
var _str = json_stringify({number : 4})

var _file = file_text_open_write(working_directory + "json.txt");
file_text_write_string(_file, _str);
file_text_close(_file);

show_debug_message("_file: " + string(_file))
