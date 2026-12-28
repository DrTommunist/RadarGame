
draw_self();

draw_text(50, 50, drone_angle);
draw_text(50, 25, point_direction(0, 0, velocity_x, velocity_y));

//Draw sensor line

var _dx = lengthdir_x(sensor_length, sensor_angle);
var _dy = lengthdir_y(sensor_length, sensor_angle);

draw_line_width_colour(x, y, x + _dx, y + _dy, 3, sensor_colour, sensor_colour);
