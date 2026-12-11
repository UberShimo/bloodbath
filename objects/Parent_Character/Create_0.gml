event_inherited();

//Outline shader stuff
texel_handle = shader_get_uniform(Shd_Outline, "inTexel");
outline_handle = shader_get_uniform(Shd_Outline, "outlineColor");

outline_color = global.standard_outline_color; // Is an array of colors!!!

// face proper way
if(x > room_width/2){
	image_xscale *= -1;
}
depth = -1;

#region Random stuff
controller_index = -1;
player_number = 0; // The number that floats over your head
is_controllable = false;
is_respawning = false;
is_CPU = false;
exit_count = 0;
exit_count_goal = 120;
player_color = c_white;
draw_mini_ui = global.chaos_mode;
mini_ui_y = 0;
exit_text_x = -20;
exit_text_y = -24;
if(global.chaos_mode){
	exit_text_y = -52;
}
meter_shake_amount = 12;
meter_shake = 0;
meter_channel_draw_amount = 0;
meter_channel_draw_change_amount = 0.05;
meter_channel_max_draw_amount = 0.5;
is_meter_stunned = false;
cant_be_focused = false; // Makes it so opponent wont turn toward you
move_list = Dojo_Move_List;
#endregion

#region Initialize input values / buffers
buffer_duration = 16;

forward_hold = false;
backward_hold = false;
down_hold = false;
up_hold = false;
forward_pressed = 0;
backward_pressed = 0;
right_pressed = 0;
left_pressed = 0;
right_hold = false;
left_hold = false;
down_pressed = 0;
jump_pressed = 0;
jump_hold = false;
light_attack_pressed = 0;
light_attack_hold = false;
medium_attack_pressed = 0;
medium_attack_hold = false;
heavy_attack_pressed = 0;
heavy_attack_hold = false;
meter_pressed = 0;
meter_hold = false;
dash_pressed = 0;
dash_hold = false;
start_hold = false;
select_hold = false;
rs_up = false;
rs_down = false;
rs_right = false;
rs_left = false;
down_right_pressed = 0;
down_left_pressed = 0;
double_down_pressed = 0;
diagonal_input_hold = false;
platdrop_pressed = false;
platdrop_hold = false;
faceback_hold = false;
cancel_prevent_hold = false;
#endregion

#region Sprites
stand_spr = noone;
forward_spr = noone;
backward_spr = noone;
dash_forward_spr = noone;
dash_backward_spr = noone;
crouch_spr = noone;
ascend_spr = noone;
descend_spr = noone;
stunned_spr = noone;
launched_spr = noone;
jump_spr = noone;
land_spr = noone;
parry_spr = noone;
meter_pull_spr = noone;
pose1_spr = noone;
pose2_spr = noone;
pose3_spr = noone;
face = Spr_Dojo_Faces;
face_index = 0;
#endregion

#region Stats
// Fixed stats... ish
HP = 120;
max_HP = HP;
meter = 50;
max_meter = 100;
hearts = global.heart_amount;
can_cancel = false;
cancels = 3;
max_cancels = cancels;
dash_cancel_max_amount = 0.75; // % based
parry_duration = 48;
parry_active_frames = 10; // Counts down in real time even if time is slowed/has stopped
meter_gain_by_approaching = 10/60; // 10 meter / second
meter_gain_by_dashing = 3;
// Variating stats
start_speed = 1;
max_speed = 6;
acceleration = 0.1;
grip = global.standard_grip; // Slippy: 0.3, Standard: 0.5, Steady: 0.7
air_control = 0.1;
air_grip = 0; // This grip replaces original grip when above 0
dash_speed = 12;
dash_lift = 0; // Only used for Bow basically...
dash_blink = 16;
dash_duration = 24;
dash_grip = 1;
jump_power = 12;
mini_jump_power = 0.6; // % based
extra_jump_strength = 0.8; // % based
extra_jumps = 1;
extra_jumps_left = extra_jumps;
jump_startup = 4; // Amount of frames to take off from ground
jump_control = 2; // How much you can set your h_velocity when jumping
weight = global.standard_weight; // Light: 0.6, Standard: 0.7, Heavy: 0.8
max_fall_speed = 16;
character_width = 24;
character_height = global.standard_height; // Short: 48, Standard: 64, Tall: 80
// Original stats
original_grip = grip;
original_weight = weight;
#endregion

#region Gameplay related
action = noone;
last_action = noone; // Used for checking if cancel is legit
cancel_effect = noone;
launcher_shake_amount = 2;
doing_action_by_canceling = false;
hitbox_list = ds_list_create();
legit_hit_check = false;
hit_direction = 0; // 1 = hit from right. -1 = hit from left
cancelable_recovery_frames = global.cancelable_recovery_frames;
closest_enemy = self;
multi_hit_action_index = 0; // When one move does many attacks this variable keeps track on what attack you are on
wall_bounce_limit = 5;
ground_bounce_limit = 10;
grounded = false;
priority_struck = false; // When you get hit by a priority hitbox. Sweetspots usually. This variable resets in alarm[9]
colliding_wall = noone;
character_push_away_amount = 8;
mini_jump_disabled = false; // Used so characters can properly get launched into air without losing v_velocity
is_parrying = false;
is_unstoppable = false;
is_invincible = false;
is_collidable = true;
is_unstable = false; // Used for landing clumsy. Used on most aerial moves.
is_in_wall = false;
is_close_to_wall = false;
goes_through_collision = false; // SUPER rarely used since this is risky business
goes_through_platforms = false; // Only used during certain moves
DoT_tick_dmg = 0; // Poison only lol
DoT_alarm = 0; // Poison only lol
meter_pull_target = noone;
meter_pull_charge_duration = 30; // Frames
grip_multiplier = 1; // Can be changed by grip changing surfaces!
#endregion

#region Alarms
action_alarm = 0;
parry_alarm = 0;
jump_alarm = 0;
recover_alarm = 0;
time_reset_alarm = 0;
respawn_alarm = 0;
invincibility_alarm = 0;
death_alarm = 0;
priority_struck_alarm = 0;
mini_jump_disabled_alarm = 0;
#endregion

#region startup/recovery frames
startup_frames_5F = 24;
recovery_frames_5F = 24;
startup_frames_2F = 24;
recovery_frames_2F = 24;
startup_frames_8F = 24;
recovery_frames_8F = 24;
startup_frames_5L = 24;
recovery_frames_5L = 24;
startup_frames_2L = 24;
recovery_frames_2L = 24;
startup_frames_8L = 24;
recovery_frames_8L = 24;
startup_frames_5S = 24;
recovery_frames_5S = 24;
startup_frames_2S = 24;
recovery_frames_2S = 24;
startup_frames_8S = 24;
recovery_frames_8S = 24;
startup_frames_ULTRA = 24;
recovery_frames_ULTRA = 24;
#endregion

// Methods
die = function(){
	action = "Stunned";
	HP = 0;
	shake_amount = 20;
	object_time = 0;
	time_reset_alarm = 30;
	death_alarm = 30;
}

action_trigger = function(){
	// Activated by action_alarm.
	// This function performs the queued action. Like spawning hitboxes and shit...
}

universal_action_trigger = function(){
	// Activated by action_alarm.
	// This function contains all universal moves.
	if(action == "Meter Pull"){
		if(instance_exists(meter_pull_target)){
			attack = instance_create_depth(meter_pull_target.x, meter_pull_target.y, 0, Obj_Meter_Pull_hitbox);
			attack.initiate(self);
		
			meter -= 50;
		}
		
		sprite_index = meter_pull_spr;
		image_index = 0;
		recover_alarm = 1;
	}
}

reset_buffers = function(){
	forward_pressed = 0;
	down_pressed = 0;
	backward_pressed = 0;
	jump_pressed = 0;
	heavy_attack_pressed = 0;
	light_attack_pressed = 0;
	medium_attack_pressed = 0;
	dash_pressed = 0;
	meter_pressed = 0;
	down_right_pressed = 0;
	down_left_pressed = 0;
	double_down_pressed = 0;
}

// Slightly wierd function since it sometimes is used where you dont really face closest enemy...
face_closest_enemy = function(){
	find_closest_enemy();
	
	// Normal facing action time
	if(!global.chaos_mode
	&& !global.target_run_mode
	&& instance_number(Parent_Character) > 1){
		current_xscale = image_xscale;
		
		if(x < closest_enemy.x){
			image_xscale = object_scale;
		}
		else{
			image_xscale = -object_scale;
		}
	
		if(faceback_hold){
			image_xscale *= -1;
		}
	}
	// You are alone... Or in chaos mode!
	else if(backward_hold){
		image_xscale *= -1;
		// CPU specific so it dont get stuck in turn around loop
		if(is_CPU){
			backward_hold = false;
			forward_hold = true;
		}
	}
}

find_closest_enemy = function(){
	closest_enemy = self;
	enemy_distance = room_width;
	
	// Loop through characters and find closest enemy
	for(i = 0; i < instance_number(Parent_Character); i++){
		if(instance_find(Parent_Character, i).index != index
		&& !instance_find(Parent_Character, i).cant_be_focused){
			enemy = instance_find(Parent_Character, i);
			temp_distance = abs(x-enemy.x);
			if(temp_distance < enemy_distance){
				enemy_distance = temp_distance;
				closest_enemy = enemy;
			}
		}
	}
}

read_input = function(){
	if(controller_index < 0){ // No CPUs in this code block!
		exit;
	}
	// Held variables
	forward_held = forward_hold;
	backward_held = backward_hold;
	down_held = down_hold;
	
	if(controller_index >= 9){ // keyboard
		#region keyboard input read
		if(controller_index == 9){
			map = global.k1_bindings;
		}
		else{
			map = global.k2_bindings;
		}
			
		if(is_controllable){
			// Facing right
			if(image_xscale > 0){
				forward_hold = keyboard_check(ds_map_find_value(map, "right"));
		
				if(!forward_held && forward_hold){
					forward_pressed = buffer_duration;
				}
		
				backward_hold = keyboard_check(ds_map_find_value(map, "left"));
		
				if(!backward_held && backward_hold){
					backward_pressed = buffer_duration;
				}
			}
			// Facing left
			else{
				forward_hold = keyboard_check(ds_map_find_value(map, "left"));
		
				if(!forward_held && forward_hold){
					forward_pressed = buffer_duration;
				}
		
				backward_hold = keyboard_check(ds_map_find_value(map, "right"));
		
				if(!backward_held && backward_hold){
					backward_pressed = buffer_duration;
				}
			}
		
			// Right pressed
			if(keyboard_check(ds_map_find_value(map, "right"))){
				right_pressed = buffer_duration;
				left_pressed = 0;
			}
		
			// Left pressed
			if(keyboard_check(ds_map_find_value(map, "left"))){
				left_pressed = buffer_duration;
				right_pressed = 0;
			}
			
			// Right hold
			if(keyboard_check(ds_map_find_value(map, "right"))){
				right_hold = true;
			}
			else{
				right_hold = false;
			}
		
			// Left hold
			if(keyboard_check(ds_map_find_value(map, "left"))){
				left_hold = true;
			}
			else{
				left_hold = false;
			}
		
			// Down
			down_hold = keyboard_check(ds_map_find_value(map, "down"));
	
			// Up hold
			up_hold = keyboard_check(ds_map_find_value(map, "up"));
	
			// Faceback hold
			faceback_hold = keyboard_check(ds_map_find_value(map, "faceback"));
	
			// Cancel prevent hold 
			cancel_prevent_hold = keyboard_check(ds_map_find_value(map, "no cancel"));

			// Jump
			if(keyboard_check_pressed(ds_map_find_value(map, "jump")) && !select_hold){ // No jumping while holding select!
				jump_pressed = buffer_duration;
			}
			jump_hold = keyboard_check(ds_map_find_value(map, "jump"));
	
			// Action buttons
			if(keyboard_check_pressed(ds_map_find_value(map, "light attack"))){
				light_attack_pressed = buffer_duration;
			}
			light_attack_hold = keyboard_check(ds_map_find_value(map, "light attack"));
	
			if(keyboard_check_pressed(ds_map_find_value(map, "medium attack"))){
				medium_attack_pressed = buffer_duration;
			}
			medium_attack_hold = keyboard_check(ds_map_find_value(map, "medium attack"));
	
			if(keyboard_check_pressed(ds_map_find_value(map, "heavy attack"))){
				heavy_attack_pressed = buffer_duration;
			}
			heavy_attack_hold = keyboard_check(ds_map_find_value(map, "heavy attack"));
			
			if(keyboard_check_pressed(ds_map_find_value(map, "meter"))){
				meter_pressed = buffer_duration;
			}
			meter_hold = keyboard_check(ds_map_find_value(map, "meter"));
	
			if(keyboard_check_pressed(ds_map_find_value(map, "dash"))){
				dash_pressed = buffer_duration;
			}
			dash_hold = keyboard_check(ds_map_find_value(map, "dash"));
	
			// Platdrop (this is one special since it doesnt use the buffer_duration)
			if(down_hold && keyboard_check_pressed(ds_map_find_value(map, "dash"))){
				platdrop_pressed = true;
			}
			else{
				platdrop_pressed = false;
			}
			if(dash_hold && down_hold){
				platdrop_hold = true;
			}
			else{
				platdrop_hold = false;
			}
		}
		// Inputs that read outside of controllability!
	
		// Start
		start_hold = keyboard_check(ds_map_find_value(map, "start"));
		// Select
		select_hold =  keyboard_check(ds_map_find_value(map, "select"));
		
		#region Poses
		if(select_hold && right_hold){
			rs_right = true;
		}
		else{
			rs_right = false;
		}
		if(select_hold && left_hold){
			rs_left = true;
		}
		else{
			rs_left = false;
		}
		if(select_hold && down_hold){
			rs_down = true;
		}
		else{
			rs_down = false;
		}
		if(select_hold && up_hold){
			rs_up = true;
		}
		else{
			rs_up = false;
		}
		// Remove some inputs while holding select
		if(select_hold){
			forward_hold = false;
			backward_hold = false;
			down_hold = false;
		}
		#endregion
		#endregion
	}
	else{ // Controller
		#region controller input read
		map = global.controller_bindings[controller_index];
		
		if(is_controllable){
			// Facing right
			if(image_xscale > 0){
				forward_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "right"))
				|| gamepad_axis_value(controller_index, gp_axislh) > 0.5;
		
				if(!forward_held && forward_hold){
					forward_pressed = buffer_duration;
				}
		
				backward_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "left"))
				|| gamepad_axis_value(controller_index, gp_axislh) < -0.5;
		
				if(!backward_held && backward_hold){
					backward_pressed = buffer_duration;
				}
			}
			// Facing left
			else{
				forward_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "left"))
				|| gamepad_axis_value(controller_index, gp_axislh) < -0.5;
		
				if(!forward_held && forward_hold){
					forward_pressed = buffer_duration;
				}
		
				backward_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "right"))
				|| gamepad_axis_value(controller_index, gp_axislh) > 0.5;
		
				if(!backward_held && backward_hold){
					backward_pressed = buffer_duration;
				}
			}
		
			// Right pressed
			if(gamepad_button_check(controller_index, ds_map_find_value(map, "right")) || gamepad_axis_value(controller_index, gp_axislh) > 0.5){
				right_pressed = buffer_duration;
				left_pressed = 0;
			}
		
			// Left pressed
			if(gamepad_button_check(controller_index, ds_map_find_value(map, "left")) || gamepad_axis_value(controller_index, gp_axislh) < -0.5){
				left_pressed = buffer_duration;
				right_pressed = 0;
			}
			
			// Right hold
			if(gamepad_button_check(controller_index, ds_map_find_value(map, "right")) || gamepad_axis_value(controller_index, gp_axislh) > 0.5){
				right_hold = true;
			}
			else{
				right_hold = false;
			}
		
			// Left hold
			if(gamepad_button_check(controller_index, ds_map_find_value(map, "left")) || gamepad_axis_value(controller_index, gp_axislh) < -0.5){
				left_hold = true;
			}
			else{
				left_hold = false;
			}
		
			// Down
			down_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "down"))
			|| gamepad_axis_value(controller_index, gp_axislv) > 0.5;
	
			// Up hold
			up_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "up"))
			|| gamepad_axis_value(controller_index, gp_axislv) < -0.5;
	
			// Faceback hold
			faceback_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "faceback"));
	
			// Cancel prevent hold 
			cancel_prevent_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "no cancel"));

			// Jump
			if(gamepad_button_check_pressed(controller_index, ds_map_find_value(map, "jump")) && !select_hold){ // No jumping while holding select!
				jump_pressed = buffer_duration;
			}
			jump_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "jump"));
	
			// Action buttons
			if(gamepad_button_check_pressed(controller_index, ds_map_find_value(map, "light attack"))){
				light_attack_pressed = buffer_duration;
			}
			light_attack_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "light attack"));
	
			if(gamepad_button_check_pressed(controller_index, ds_map_find_value(map, "medium attack"))){
				medium_attack_pressed = buffer_duration;
			}
			medium_attack_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "medium attack"));
	
			if(gamepad_button_check_pressed(controller_index, ds_map_find_value(map, "heavy attack"))){
				heavy_attack_pressed = buffer_duration;
			}
			heavy_attack_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "heavy attack"));
	
			if(gamepad_button_check_pressed(controller_index, ds_map_find_value(map, "meter"))){
				meter_pressed = buffer_duration;
			}
			meter_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "meter"));
	
			if(gamepad_button_check_pressed(controller_index, ds_map_find_value(map, "dash"))){
				dash_pressed = buffer_duration;
			}
			dash_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "dash"));
	
			// Platdrop (this is one special since it doesnt use the buffer_duration)
			if(down_hold && gamepad_button_check_pressed(controller_index, ds_map_find_value(map, "dash"))){
				platdrop_pressed = true;
			}
			else{
				platdrop_pressed = false;
			}
			if(dash_hold && down_hold){
				platdrop_hold = true;
			}
			else{
				platdrop_hold = false;
			}
		}
		// Inputs that read outside of controllability!
	
		// Start
		start_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "start"));
		// Select
		select_hold = gamepad_button_check(controller_index, ds_map_find_value(map, "select"));
	
		// Right stick input (Poses)
		rs_up = gamepad_axis_value(controller_index, gp_axisrv) < -0.5;
		rs_down = gamepad_axis_value(controller_index, gp_axisrv) > 0.5;
		rs_right = gamepad_axis_value(controller_index, gp_axisrh) > 0.5;
		rs_left = gamepad_axis_value(controller_index, gp_axisrh) < -0.5;
		#endregion
	}
	
	// Down forward
	if(down_pressed && !down_hold && right_pressed){
		down_right_pressed = buffer_duration;
	}
	if(down_pressed && !down_hold && left_pressed){
		down_left_pressed = buffer_duration;
	}
	// Double down
	if(down_pressed > 0 && !down_held && down_hold){
		// Reset some other buffers
		down_right_pressed = 0;
		down_left_pressed = 0;
		double_down_pressed = buffer_duration;
	}
	if(!down_held && down_hold){
		down_pressed = buffer_duration;
	}
	// Diagonal
	if(down_hold && (forward_hold || backward_hold)){
		diagonal_input_hold = true;
	}
	else{
		diagonal_input_hold = false;
	}
}
	
reset_physics = function(){
	grip = original_grip;
	velocity_friction = 0;
	air_grip = 0;
	weight = original_weight;
	multi_hit_action_index = 0;
	is_collidable = true;
	is_unstable = false;
	goes_through_collision = false;
	goes_through_platforms = false;
	object_time = 1;
}

action_button_pressed = function(){
	if(!select_hold && (light_attack_pressed || medium_attack_pressed || heavy_attack_pressed || dash_pressed)){ // Select + Input is for doing other stuff...
		return true;
	}
	return false;
}

check_for_cancel = function(){
	if(can_cancel && cancels > 0
	&& recover_alarm < cancelable_recovery_frames && recover_alarm > 0
	&& action != "Stunned" && action != "Jump" && !cancel_prevent_hold){
		doing_action_by_canceling = true;
		return true;
	}
	return false;
}

save_current_state = function(){
	last_action = action;
	last_action_alarm = action_alarm;
	last_recover_alarm = recover_alarm;
	last_sprite = sprite_index;
	last_image_index = image_index;
	last_image_xscale = image_xscale;
	last_image_yscale = image_yscale;
	last_h_velocity = h_velocity;
	last_v_velocity = v_velocity;
	last_grip = grip;
	last_multi_hit_action_index = multi_hit_action_index;
	last_meter = meter;
}

do_cancel = function(){
	// Nerf h_velocity so dash cancel is more consistent
	if(abs(h_velocity) > dash_speed*dash_cancel_max_amount && action == "Dash"){
		if(h_velocity > 0){
			h_velocity = dash_speed*dash_cancel_max_amount;
		}
		else{
			h_velocity = -dash_speed*dash_cancel_max_amount;
		}
	}
	recover_alarm = 0;
	cancels -= 1;
	multi_hit_action_index = 0;
	if(global.infinite_cancels_mode){
		cancels = max_cancels;
	}
	can_cancel = false;
	cancel_effect = instance_create_depth(x, y, 1, Eff_Cancel);
	cancel_effect.initiate(self);
}

cancel_the_cancel = function(){
	action = last_action;
	action_alarm = last_action_alarm;
	recover_alarm = last_recover_alarm;
	sprite_index = last_sprite;
	image_index = last_image_index;
	image_xscale = last_image_xscale;
	image_yscale = last_image_yscale;
	h_velocity = last_h_velocity;
	v_velocity = last_v_velocity;
	grip = last_grip;
	shake_amount = 0;
	multi_hit_action_index = last_multi_hit_action_index;
	meter = last_meter;
	instance_destroy(cancel_effect);
}

blink_h = function(x_val, cross_up = false){
	// Prep
	x_check = 1;
	loops = abs(x_val);
	if(x_val < 0){
		x_check = -1;
	}
	// Moving time
	if(cross_up){
		while(loops > 0 && !place_meeting(x+x_check, y, Parent_Collision)){
			x += x_check;
			loops -= 1;
		}
	}
	else{
		while(loops > 0
		&& !place_meeting(x+x_check, y, Parent_Collision)
		&& !place_meeting(x-x_check*8, y, Parent_Character)){ // -x_check*8 so you get really tight and personal if you blink into opponent
			x += x_check;
			loops -= 1;
		}
	}
}

check_collision = function(h_vel = 0, v_vel = 0){
	return collision_rectangle(x-character_width/2+h_vel, y-character_height/2+v_vel, x+character_width/2+h_vel, y+character_height/2+v_vel, Parent_Collision, false, false);
}

platform_check = function(){
	platform = noone;
	if(collision_rectangle(x-character_width/2, y, x+character_width/2, y+character_height/2+v_velocity, Obj_Platform, false, false)){
		platform = collision_rectangle(x-character_width/2, y, x+character_width/2, y+character_height/2+v_velocity, Obj_Platform, false, false);
		if(y+character_height/2 > platform.y+1){ // +1 margin works
			return false;
		}
	}
	return !goes_through_platforms && !platdrop_hold && v_velocity >= 0 && platform != noone;
}

ground_check = function(){
	return collision_rectangle(x-character_width/2, y+character_height/2-1, x+character_width/2, y+character_height/2+1, Parent_Collision, false, false) // Slim rectangle check at feet
	|| (!(platdrop_hold && action == noone) && v_velocity >= 0 && collision_rectangle(x-character_width/2, y+character_height/2-1, x+character_width/2, y+character_height/2+1, Obj_Platform, false, false)); // Slim rectangle check at feet
}

extra_hurt_logic = function(attack){
	// Does something extra happen when you get hit???
}