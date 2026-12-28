//Check for player input
key_rotate_left = keyboard_check(vk_left) or keyboard_check(ord("A"));
key_rotate_right = keyboard_check(vk_right) or keyboard_check(ord("D"));
key_forward = keyboard_check(vk_up) or keyboard_check(ord("W"));
key_backward = keyboard_check(vk_down) or keyboard_check(ord("S")); 

//Apply rotational movement
var _turn_input = key_rotate_right - key_rotate_left;
angular_velocity += _turn_input * rotational_acceleration;
angular_velocity *= rotational_friction;
angular_velocity = clamp(angular_velocity, -max_turning_speed, max_turning_speed);
drone_angle += angular_velocity;
drone_angle = drone_angle mod 360;

//Change drone image to match rotation
image_index = round(drone_angle / 22.5) mod frame_number;
//image_angle = -drone_angle;

//Apply linear movement
var _forward_input = (key_forward - key_backward) * acceleration;
velocity_x += lengthdir_x(_forward_input, -drone_angle);
velocity_y += lengthdir_y(_forward_input, -drone_angle);
velocity_x *= linear_friction;
velocity_y *= linear_friction;
//Speed clamp
var _current_speed = abs(point_distance(0, 0, velocity_x, velocity_y));
if _current_speed > max_forward_speed {
	var _scale = max_forward_speed / _current_speed;
	velocity_x *= _scale;
	velocity_y *= _scale;
}
x += velocity_x;
y += velocity_y;

//Update sensor sweep
sensor_angle--;

//Detect object


var _dx = x + lengthdir_x(sensor_length, sensor_angle);
var _dy = y + lengthdir_y(sensor_length, sensor_angle);

var _obj = collision_line(x, y, _dx, _dy, obj_mountain, false, true);
with _obj {
	detected = true;	
}

