if (follow != noone) {
	x = follow.x;
	y = follow.y+(main_display_height/2)+(bordering/2);
}

camera_set_view_pos(view_camera[0], x- (cam_width * 0.5), y - (cam_height * 0.5)); 