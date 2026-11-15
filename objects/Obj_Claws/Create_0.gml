event_inherited();

#region Sprites
stand_spr = Spr_Claws_Stand;
forward_spr = Spr_Claws_Forward;
backward_spr = Spr_Claws_Backward;
dash_forward_spr = Spr_Claws_Dash_Forward;
dash_backward_spr = Spr_Claws_Dash_Backward;
crouch_spr = Spr_Claws_Crouch;
ascend_spr = Spr_Claws_Ascend;
descend_spr = Spr_Claws_Descend;
stunned_spr = Spr_Claws_Stunned;
launched_spr = Spr_Claws_Launched;
jump_spr = Spr_Claws_Crouch;
land_spr = Spr_Claws_Land;
parry_spr = Spr_Claws_Parry;
meter_pull_spr = Spr_Claws_Meter_Pull;
pose1_spr = Spr_Claws_Pose1;
pose2_spr = Spr_Claws_Pose2;
pose3_spr = Spr_Claws_Pose3;
face = Spr_Claws_Faces;
#endregion

#region Stats
max_speed = 7;
acceleration = 0.4;
air_control = 0.05;
grip = global.slippy_grip;
dash_speed = 8;
dash_blink = 20;
dash_duration = 24;
dash_grip = 0.6;
jump_power = 12;
mini_jump_power = 0.6; // % based
extra_jump_strength = 0.8; // % based
extra_jumps = 1;
extra_jumps_left = extra_jumps;
jump_control = 1;
weight = global.standard_weight;
max_fall_speed = 16;
character_width = 24;
character_height = global.standard_height;
// Original stats
original_grip = grip;
original_weight = weight;
#endregion

#region startup/recovery frames
startup_frames_5F = generate_sprite_frames(Spr_Claws_5F_startup);
recovery_frames_5F = generate_sprite_frames(Spr_Claws_5F_recovery);
startup_frames_2F = generate_sprite_frames(Spr_Claws_2F_startup);
recovery_frames_2F = generate_sprite_frames(Spr_Claws_2F_recovery);
startup_frames_8F = generate_sprite_frames(Spr_Claws_8F_startup);
recovery_frames_8F = generate_sprite_frames(Spr_Claws_8F_recovery);
startup_frames_5L = generate_sprite_frames(Spr_Claws_5L_startup);
recovery_frames_5L = generate_sprite_frames(Spr_Claws_5L_recovery);
startup_frames_2L = generate_sprite_frames(Spr_Claws_2L_startup);
recovery_frames_2L = generate_sprite_frames(Spr_Claws_2L_recovery);
startup_frames_8L = generate_sprite_frames(Spr_Claws_8L_startup);
recovery_frames_8L = generate_sprite_frames(Spr_Claws_8L_recovery);
startup_frames_5S = generate_sprite_frames(Spr_Claws_5S_startup);
recovery_frames_5S = generate_sprite_frames(Spr_Claws_5S_recovery);
startup_frames_2S = generate_sprite_frames(Spr_Claws_2S_startup);
recovery_frames_2S = generate_sprite_frames(Spr_Claws_2S_recovery);
startup_frames_8S = generate_sprite_frames(Spr_Claws_8S_startup);
recovery_frames_8S = generate_sprite_frames(Spr_Claws_8S_recovery);
startup_frames_skyring = generate_sprite_frames(Spr_Claws_Skyring_startup);
recovery_frames_skyring = generate_sprite_frames(Spr_Claws_Skyring_recovery);
startup_frames_dive = generate_sprite_frames(Spr_Claws_Dive_startup);
startup_frames_forced_dive = generate_sprite_frames(Spr_Claws_Dive_startup)*3;
recovery_frames_dive = generate_sprite_frames(Spr_Claws_Dive_recovery);
startup_frames_penguin = generate_sprite_frames(Spr_Claws_Penguin_startup);
recovery_frames_penguin = generate_sprite_frames(Spr_Claws_Penguin_recovery);
startup_frames_backflip = generate_sprite_frames(Spr_Claws_Backflip_startup);
recovery_frames_backflip = generate_sprite_frames(Spr_Claws_Backflip_recovery);
startup_frames_spinneroo = generate_sprite_frames(Spr_Claws_Spinneroo_startup);
recovery_frames_spinneroo = generate_sprite_frames(Spr_Claws_Spinneroo_recovery);
startup_frames_spikerise = generate_sprite_frames(Spr_Claws_Spikerise_startup);
recovery_frames_spikerise = generate_sprite_frames(Spr_Claws_Spikerise_recovery);
startup_frames_rewind = generate_sprite_frames(Spr_Claws_Teleport_startup);
#endregion

// Claws related
move_list = Claws_Move_List;
spin_movement_speed = 3;
is_spinning = false;
ring1 = noone;
ring2 = noone;
is_hypermode = false;
hypermode_alarm = 0;
rewind_list = ds_list_create();
rewind_length = 120;
ULTRA_duration = 240;

action_trigger = function(){
	shake_amount = 0;
	
	// Normal moves
	if(action == "8F"){
		if(multi_hit_action_index == 0){
			attack = instance_create_depth(x, y, 0, Obj_Claws_8F_hitbox);
			attack.initiate(self);
		
			sprite_index = Spr_Claws_8F_recovery;
			image_index = 0;
			recover_alarm = recovery_frames_8F;
			action_alarm = 12;
			multi_hit_action_index += 1;
		}
		else if(multi_hit_action_index == 1){
			attack = instance_create_depth(x, y, 0, Obj_Claws_8F_hitbox);
			attack.initiate(self);
		}
	}
	else if(action == "2F"){
		blink_h(2*image_xscale, false);
		h_velocity += 1*image_xscale;
		
		attack = instance_create_depth(x, y, 0, Obj_Claws_2F_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Claws_2F_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_2F;
	}
	else if(action == "5F"){
		blink_h(4*image_xscale, false);
		h_velocity += 3*image_xscale;
		
		attack = instance_create_depth(x, y, 0, Obj_Claws_5F_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Claws_5F_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_5F;
	}
	else if(action == "8L"){
		attack = instance_create_depth(x, y, 0, Obj_Claws_8L_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Claws_8L_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_8L;
	}
	else if(action == "2L"){
		blink_h(12*image_xscale, false);
		h_velocity = 5*image_xscale;
		
		attack = instance_create_depth(x, y, 0, Obj_Claws_2L_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Claws_2L_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_2L;
	}
	else if(action == "5L"){
		blink_h(32*image_xscale, false);
		
		attack = instance_create_depth(x, y, 0, Obj_Claws_5L_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Claws_5L_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_5L;
	}
	else if(action == "8S"){
		attack = instance_create_depth(x, y, 0, Obj_Claws_8S_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Claws_8S_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_8S;
	}
	else if(action == "2S"){
		blink_h(16*image_xscale, false);
		
		attack = instance_create_depth(x, y, 0, Obj_Claws_2S_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Claws_2S_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_2S;
	}
	else if(action == "5S"){
		h_velocity = -6*image_xscale;
		
		attack = instance_create_depth(x, y, 0, Obj_Claws_5S_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Claws_5S_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_5S;
	}
	// Special moves
	else if(action == "H Skyring"){
		if(instance_exists(ring1)){
			spawn_effect(ring1.x, ring1.y, 1, Eff_Ring, 1, 0.1, c_fuchsia, 1, 1, 0.2);
			instance_destroy(ring1);
		}
		ring1 = instance_create_depth(x, y, 0, Obj_Claws_Skyring);
		ring1.initiate(self);
		ring1.h_velocity = -3*image_xscale;
		ring1.h_acceleration = 0.04*image_xscale;
		ring1.v_velocity = -1.5;
		ring1.weight = 0.008;
		ring1.h_max_speed = 3;
		
		sprite_index = Spr_Claws_Skyring_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_skyring;
	}
	else if(action == "V Skyring"){
		if(instance_exists(ring2)){
			spawn_effect(ring2.x, ring2.y, 1, Eff_Ring, 1, 0.1, c_fuchsia, 1, 1, 0.2);
			instance_destroy(ring2);
		}
		ring2 = instance_create_depth(x, y, 0, Obj_Claws_Skyring);
		ring2.initiate(self);
		ring2.h_velocity = -1*image_xscale;
		ring2.h_acceleration *= 0.5*image_xscale;
		ring2.v_velocity = -2.8;
		ring2.weight = 0.025;
		ring2.h_max_speed = 1;
		ring2.image_angle = 90;
		
		sprite_index = Spr_Claws_Skyring_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_skyring;
	}
	else if(action == "Dive"){
		attack = instance_create_depth(x, y, 0, Obj_Claws_Dive_hitbox);
		attack.initiate(self);
		
		h_velocity = 8*image_xscale;
		v_velocity = 16;
		grip = 1;
		is_unstable = true;
		
		sprite_index = Spr_Claws_Dive_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_dive;
	}
	else if(action == "Penguin"){
		attack = instance_create_depth(x, y, 0, Obj_Claws_Penguin_hitbox);
		attack.initiate(self);
		
		h_velocity = 8*image_xscale;
		grip = 0.15;
		is_collidable = false;
		
		sprite_index = Spr_Claws_Penguin_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_penguin;
	}
	else if(action == "Backflip"){
		h_velocity = -5*image_xscale;
		v_velocity = -9;
		can_cancel = true;
		
		sprite_index = Spr_Claws_Backflip_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_backflip;
	}
	else if(action == "Spinneroo"){
		if(multi_hit_action_index == 0){
			attack = instance_create_depth(x, y, 0, Obj_Claws_Spinneroo_hitbox);
			attack.initiate(self);
			
			is_spinning = true;
			
			sprite_index = Spr_Claws_Spinneroo_recovery;
			image_index = 0;
			recover_alarm = recovery_frames_spinneroo;
			action_alarm = 9;
			multi_hit_action_index += 1;
		}
		else if(multi_hit_action_index < 4){
			attack = instance_create_depth(x, y, 0, Obj_Claws_Spinneroo_hitbox);
			attack.initiate(self);
		
			action_alarm = 9;
			multi_hit_action_index += 1;
		}
		else{
			attack = instance_create_depth(x, y, 0, Obj_Claws_Spinneroo_finish_hitbox);
			attack.initiate(self);
			reset_physics();
			is_spinning = false;
		}
	}
	// Meter moves
	else if(action == "Spikerise"){
		attack = instance_create_depth(x+24*image_xscale, y+character_height/2*image_yscale, 0, Obj_Claws_Spike_Spawner);
		attack.initiate(self);
		
		sprite_index = Spr_Claws_Spikerise_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_spikerise;
	}
	else if(action == "Rewind"){
		action = noone;
		
		eff = instance_create_depth(x, y, depth, Eff_Claws_Teleport);
		eff.image_xscale = image_xscale;
		
		// Find oldest position
		pos = ds_list_find_value(rewind_list, 0);
		ds_list_clear(rewind_list);
		x = pos[0];
		y = pos[1];
		// Cacnels are back!
		cancels = max_cancels;
		effect = instance_create_depth(x, y, 1, Eff_Cancel);
		effect.initiate(self);
		face_closest_enemy();
	}
	else{
		action = noone;
	}
}