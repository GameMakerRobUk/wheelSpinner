function wheel_get_current_number(_offset_degrees = 0) {
    // optional offset where numbers[0] sits relative to the gauge (default 0)

    var _rot = normalise_angle(rotation_wheel);   //  -180..180 or 0..360 depending on your normalise_angle
    // convert to 0..360 range (safe)
    if (_rot < 0) _rot += 360;

    // mirror the angle because wheel rotation is reversed
    _rot = 360 - _rot;
    if (_rot >= 360) _rot -= 360;

    // apply any index offset (useful if numbers[0] isn't at the 0° gauge)
    _rot += _offset_degrees;
    if (_rot >= 360) _rot -= 360;
    if (_rot < 0) _rot += 360;

    var _len = array_length(numbers);
    var _slot_size = 360 / _len;
    var _slot_index = floor(_rot / _slot_size);

    // clamp/ensure valid index (safety)
    if (_slot_index < 0) _slot_index = 0;
    if (_slot_index >= _len) _slot_index = _len - 1;

    return numbers[_slot_index];
}
