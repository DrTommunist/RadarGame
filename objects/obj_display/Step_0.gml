if (follow != noone) {
	x = follow.x;
	y = follow.y+(main_display_height/2)+(bordering/2);
}

camera_set_view_pos(view_camera[0], x - (cam_width * 0.5), y - (cam_height * 0.5)); 


//Control lights
if obj_drone.key_forward {
	accel_light = GREEN;	
} else if (obj_drone.key_backward) {
	accel_light = RED;
} else {accel_light = OFF}
if obj_drone.key_rotate_right {
	right_light = GREEN;	
} else {right_light = OFF}
if obj_drone.key_rotate_left {
	left_light = GREEN;	
} else {left_light = OFF}