event_inherited();

down_hold = false;
forward_hold = false;
backward_hold = false;
light_attack_hold = false;
medium_attack_hold = false;
heavy_attack_hold = false;
meter_hold = false;
diagonal_input_hold = false;

reset_buffers();

if(is_doing_combo_loop){
	heavy_attack_pressed = buffer_duration;
}
if(is_jumping){
	jump_pressed = buffer_duration;
	jump_hold = true;
	alarm[11] = 100;
}
if(is_dumbly_attacking){
	heavy_attack_pressed = buffer_duration;
	forward_hold = true;
	
	alarm[11] = 100;
}
