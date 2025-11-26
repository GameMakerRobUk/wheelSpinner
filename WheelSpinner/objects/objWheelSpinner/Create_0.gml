#macro GAME_SPEED game_get_speed(gamespeed_fps)
#macro GUI_W display_get_gui_width()

gauge_x = (x - sprite_get_xoffset(sprite_index)) + 421;
gauge_y = (y - sprite_get_yoffset(sprite_index)) + 28;

instance_create_depth(gauge_x, gauge_y, depth - 1, objGauge)

rotation_wheel = 0;
rotation_gauge = 0;
rotation_speed_base = -(360 / (GAME_SPEED * 3))
rotation_speed = 0;//rotation_speed_base;
rotation_so_far = 0;
current_index = 0;
extra_steps = 0;

// Create Event Additions
total_rotation_steps_needed = 0;
extra_steps_needed = 0;
current_index = 0; // Initialize current index
pin_count = 37;
target_index = -1;

enum WHEEL_STATE {idle, spinning, finishing, reverse}

state = WHEEL_STATE.idle;

numbers = [
    0, 26, 3, 35, 12, 28, 7, 29, 18, 22, 9, 31, 14, 20, 1, 33, 16,
    24, 5, 10, 23, 8, 30, 11, 36, 13, 27, 6, 34, 17, 25, 2, 21,
    4, 19, 15, 32
];