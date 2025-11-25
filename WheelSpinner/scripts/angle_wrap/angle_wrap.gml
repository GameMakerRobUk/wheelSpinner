function angle_wrap(a){
    return (a mod 360 + 360) mod 360;
}

function angle_difference(a, b){
    var d = angle_wrap(b - a);
    if (d > 180) d -= 360;
    return d;
}
