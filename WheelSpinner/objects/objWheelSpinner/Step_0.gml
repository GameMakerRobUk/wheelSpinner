//rotation += rotation_speed;

//rotation_speed += keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_down);

//rotation = 0;


rotation_wheel += keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left);
rotation_gauge += keyboard_check_pressed(vk_up) - keyboard_check_pressed(vk_down);