
//var _cam_x = camera_get_view_x(view_camera[0]) + (cam_width * 0.5);
//var _cam_y = camera_get_view_y(view_camera[0]) + (cam_height * 0.5);

//draw_sprite(spr_main_display, 0, x, y);

var _cam_x = camera_get_view_x(view_camera[0]);
var _cam_y = camera_get_view_y(view_camera[0]);

draw_sprite(spr_main_display, 0, _cam_x, _cam_y);

var _mov_lights_x = 78;
var _accel_light_y = 579;
var _left_light_y = 613;
var _right_light_y = 647;

draw_sprite(spr_led, accel_light, _cam_x + _mov_lights_x, _cam_y + _accel_light_y);
draw_sprite(spr_led, left_light, _cam_x + _mov_lights_x, _cam_y + _left_light_y);
draw_sprite(spr_led, right_light, _cam_x + _mov_lights_x, _cam_y + _right_light_y);