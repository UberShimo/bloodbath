event_inherited();

#region Sprites
stand_spr = Spr_Baller_Stand;
forward_spr = Spr_Baller_Forward;
backward_spr = Spr_Baller_Backward;
dash_forward_spr = Spr_Baller_Dash_Forward;
dash_backward_spr = Spr_Baller_Dash_Backward;
crouch_spr = Spr_Baller_Crouch;
ascend_spr = Spr_Baller_Ascend;
descend_spr = Spr_Baller_Descend;
stunned_spr = Spr_Baller_Stunned;
launched_spr = Spr_Baller_Launched;
jump_spr = Spr_Baller_Crouch;
land_spr = Spr_Baller_Land;
parry_spr = Spr_Baller_Parry;
meter_pull_spr = Spr_Baller_Meter_Pull;
pose1_spr = Spr_Baller_Pose1;
pose2_spr = Spr_Baller_Pose2;
pose3_spr = Spr_Baller_Pose3;
face = Spr_Baller_Faces;
#endregion

#region Stats
max_speed = 5;
acceleration = 0.5;
air_control = 0.15;
grip = global.standard_grip;
dash_speed = 10;
dash_blink = 8;
dash_duration = 24;
dash_grip = 1;
jump_power = 11;
mini_jump_power = 0.6; // % based
extra_jump_strength = 0.8; // % based
extra_jumps = 1;
extra_jumps_left = extra_jumps;
jump_control = 2;
weight = global.light_weight;
max_fall_speed = 16;
character_width = 32;
character_height = global.short_height;
// Original stats
original_grip = grip;
original_weight = weight;
#endregion

#region startup/recovery frames
startup_frames_5F = generate_sprite_frames(Spr_Baller_5F_startup);
recovery_frames_5F = generate_sprite_frames(Spr_Baller_5F_recovery);
startup_frames_2F = generate_sprite_frames(Spr_Baller_2F_startup);
recovery_frames_2F = generate_sprite_frames(Spr_Baller_2F_recovery);
startup_frames_8F = generate_sprite_frames(Spr_Baller_8F_startup);
recovery_frames_8F = generate_sprite_frames(Spr_Baller_8F_recovery);
startup_frames_5L = generate_sprite_frames(Spr_Baller_5L_startup);
recovery_frames_5L = generate_sprite_frames(Spr_Baller_5L_recovery);
startup_frames_2L = generate_sprite_frames(Spr_Baller_2L_startup);
recovery_frames_2L = generate_sprite_frames(Spr_Baller_2L_recovery);
startup_frames_8L = generate_sprite_frames(Spr_Baller_8L_startup);
recovery_frames_8L = generate_sprite_frames(Spr_Baller_8L_recovery);
startup_frames_5S = generate_sprite_frames(Spr_Baller_5S_startup);
recovery_frames_5S = generate_sprite_frames(Spr_Baller_5S_recovery);
startup_frames_2S = generate_sprite_frames(Spr_Baller_2S_startup);
recovery_frames_2S = generate_sprite_frames(Spr_Baller_2S_recovery);
startup_frames_8S = generate_sprite_frames(Spr_Baller_8S_startup);
recovery_frames_8S = generate_sprite_frames(Spr_Baller_8S_recovery);
startup_frames_pull = generate_sprite_frames(Spr_Baller_Ballpull_startup);
recovery_frames_pull = generate_sprite_frames(Spr_Baller_Ballpull_recovery);
startup_frames_balldash = generate_sprite_frames(Spr_Baller_Balldash_startup);
recovery_frames_balldash = 300; // Max duration 5 sec
startup_frames_whip = generate_sprite_frames(Spr_Baller_Whip_startup);
recovery_frames_whip = generate_sprite_frames(Spr_Baller_Whip_recovery);
startup_frames_headbutt = generate_sprite_frames(Spr_Baller_Headbutt_startup);
recovery_frames_headbutt = generate_sprite_frames(Spr_Baller_Headbutt_recovery); // Is also startup for whack attack
recovery_frames_whack_attack = 300;  // Max duration 5 sec
startup_frames_ULTRA = generate_sprite_frames(Spr_Baller_ULTRA_startup);
recovery_frames_ULTRA = generate_sprite_frames(Spr_Baller_ULTRA_recovery);
#endregion

// Baller related
move_list = Baller_Move_List;
is_holding_ball = true;
whack_start_velocity = 1;
whack_velocity = 0;
whack_acceleration = 1;
whack_rotation_speed = 4;
whack_image_angle = 0;
whack_self_stun = 30;
whack_bounce_off = 0.25; // % based
whack_bump_sound = Snd_Plopp;
ball = instance_create_depth(x, y, depth-1, Obj_Baller_Ball);
ball.initiate(self);
ball_explosion_max_cd = 90;
ball_explosion_cd = ball_explosion_max_cd;
ball_line_color = make_color_rgb(200, 180, 150);

action_trigger = function(){
	shake_amount = 0;
	
	// Normal moves
	if(action == "8F"){
		attack = instance_create_depth(x, y, 0, Obj_Baller_8F_hitbox);
		attack.initiate(self);
		
		v_velocity = -4;
		
		sprite_index = Spr_Baller_8F_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_8F;
		
		if(multi_hit_action_index < 5 && light_attack_hold){
			action_alarm = 8;
			multi_hit_action_index += 1;
		}
		
	}
	else if(action == "2F"){
		attack = instance_create_depth(x, y, 0, Obj_Baller_2F_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Baller_2F_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_2F;
	}
	else if(action == "5F"){
		attack = instance_create_depth(x, y, 0, Obj_Baller_5F_hitbox);
		attack.initiate(self);
		h_velocity += 4*image_xscale;
		
		sprite_index = Spr_Baller_5F_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_5F;
	}
	else if(action == "8L"){
		x_spawn = -4;
		if(multi_hit_action_index == 0){
			x_spawn = 0;
		}
		
		attack = instance_create_depth(x+x_spawn*image_xscale, y, 0, Obj_Baller_8L_hitbox);
		attack.initiate(self);
		
		h_velocity = 2*image_xscale;
		v_velocity = -1;
		
		if(multi_hit_action_index == 0){
			sprite_index = Spr_Baller_8L_recovery;
			image_index = 0;
			recover_alarm = recovery_frames_8L;
		
			action_alarm = 16;
			multi_hit_action_index += 1;
		}
	}
	else if(action == "2L"){
		attack = instance_create_depth(x, y, 0, Obj_Baller_2L_hitbox);
		attack.initiate(self);
		
		h_velocity = 1.5*image_xscale;
		v_velocity = -8;
		is_holding_ball = false;
		ball.cant_hurt_alarm = 14;
		
		sprite_index = Spr_Baller_2L_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_2L;
	}
	else if(action == "5L"){
		blink_h(8*image_xscale);
		h_velocity = 4*image_xscale;
		
		attack = instance_create_depth(x, y, 0, Obj_Baller_5L_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Baller_5L_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_5L;
	}
	else if(action == "8S"){
		// Turn around?
		if(forward_hold){
			image_xscale *= -1;
		}
		is_holding_ball = false;
		
		ball.h_velocity = 2.5*image_xscale;
		ball.v_velocity = 8;
		
		h_velocity = -start_speed*image_xscale;
		v_velocity = -jump_power*extra_jump_strength;
		
		sprite_index = Spr_Baller_8S_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_8S;
	}
	else if(action == "2S"){
		attack = instance_create_depth(x, y, 0, Obj_Baller_2S_hitbox);
		attack.initiate(self);
		
		h_velocity = 6*image_xscale;
		
		sprite_index = Spr_Baller_2S_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_2S;
	}
	else if(action == "5S"){
		is_holding_ball = false;
		
		if(forward_hold){
			ball.h_velocity = 7*image_xscale;
			ball.v_velocity = -6;
		}
		else if(backward_hold){
			ball.h_velocity = 2*image_xscale;
			ball.v_velocity = -10;
		}
		else{
			ball.h_velocity = 4*image_xscale;
			ball.v_velocity = -8;
		}
		
		if(!heavy_attack_hold){
			ball.h_velocity *= 0.8;
			ball.v_velocity *= 0.8;
		}
		
		sprite_index = Spr_Baller_5S_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_5S;
	}
	// Special moves
	else if(action == "Pull"){
		ball.is_returning = true;
		
		if(grounded){
			h_velocity = -5*image_xscale;
		}
		else{
			spd = 3;
			dir = point_direction(x, y, ball.x, ball.y);
			h_velocity += lengthdir_x(spd, dir);
			v_velocity += lengthdir_y(spd, dir);
		}
		
		sprite_index = Spr_Baller_Ballpull_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_pull;
	}
	else if(action == "Balldash"){
		// Face toward ball
		if(x > ball.x){
			image_xscale = -1;
		}
		else{
			image_xscale = 1;
		}
		
		goes_through_collision = true; // Crazy stuff
		is_collidable = false;
		
		sprite_index = Spr_Baller_Balldash_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_balldash; // Max duration 5 sec
	}
	else if(action == "Whip"){
		attack = instance_create_depth(x, y, 0, Obj_Baller_Whip_hitbox);
		attack.initiate(self);

		sprite_index = Spr_Baller_Whip_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_whip;
	}
	else if(action == "Headbutt"){
		attack = instance_create_depth(x, y, 0, Obj_Baller_Headbutt_hitbox);
		attack.initiate(self);
		
		h_velocity = 6*image_xscale;
		v_velocity = -3;
		weight = global.light_weight;
		is_unstable = true;
		
		if(is_holding_ball){
			attack.damage = 12; // Extra damage!
			h_velocity = 9*image_xscale;
			
			is_holding_ball = false;
			ball.h_velocity = -6*image_xscale;
			ball.v_velocity = 1;
		}

		sprite_index = Spr_Baller_Headbutt_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_headbutt;
	}
	else if(action == "Ball Whack Attack Start"){
		action = "Ball Whack Attack";
		whack_velocity = whack_start_velocity;

		sprite_index = Spr_Baller_Whack_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_whack_attack; // Max duration 5 sec
	}
	// Meter moves
	else if(action == "ULTRA"){
		meter -= 50;
		
		ult = instance_create_depth(x+12*image_xscale, y+32, 0, Obj_Baller_ULTRA_Spawner);
		ult.spawner = self;
			
		sprite_index = Spr_Baller_ULTRA_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_ULTRA;
	}
	else{
		action = noone;
	}
}

extra_hurt_logic = function(attack){
	is_holding_ball = false;
	ball.weight = ball.original_weight;
	ball.shake_amount = 0;
	ball.cant_hurt_alarm = 12; // Enemy should not get hit by ball when attacking you
}