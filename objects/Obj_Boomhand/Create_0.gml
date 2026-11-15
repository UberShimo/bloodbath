event_inherited();

#region Sprites
stand_spr = Spr_Boomhand_Stand;
forward_spr = Spr_Boomhand_Forward;
backward_spr = Spr_Boomhand_Backward;
dash_forward_spr = Spr_Boomhand_Dash_Forward;
dash_backward_spr = Spr_Boomhand_Dash_Backward;
crouch_spr = Spr_Boomhand_Crouch;
ascend_spr = Spr_Boomhand_Ascend;
descend_spr = Spr_Boomhand_Descend;
stunned_spr = Spr_Boomhand_Stunned;
launched_spr = Spr_Boomhand_Launched;
jump_spr = Spr_Boomhand_Crouch;
land_spr = Spr_Boomhand_Land;
parry_spr = Spr_Boomhand_Parry;
meter_pull_spr = Spr_Boomhand_Meter_Pull;
pose1_spr = Spr_Boomhand_Pose1;
pose2_spr = Spr_Boomhand_Pose2;
pose3_spr = Spr_Boomhand_Pose3;
face = Spr_Boomhand_Faces;
#endregion

#region Stats
max_speed = 5;
acceleration = 2;
grip = global.steady_grip;
air_control = 0.25;
dash_speed = 9;
dash_blink = 20;
dash_duration = 24;
dash_grip = 1;
jump_power = 10;
mini_jump_power = 0.6; // % based
extra_jump_strength = 0.8; // % based
extra_jumps = 1;
extra_jumps_left = extra_jumps;
jump_control = 2;
weight = global.standard_weight;
max_fall_speed = 16;
character_width = 40; // Actually a bit wider than usual!
character_height = global.standard_height;
// Original stats
original_grip = grip;
original_weight = weight;
#endregion

#region startup/recovery frames
startup_frames_5F = generate_sprite_frames(Spr_Boomhand_5F_startup);
recovery_frames_5F = generate_sprite_frames(Spr_Boomhand_5F_recovery);
startup_frames_2F = generate_sprite_frames(Spr_Boomhand_2F_startup);
recovery_frames_2F = generate_sprite_frames(Spr_Boomhand_2F_recovery);
startup_frames_8F = generate_sprite_frames(Spr_Boomhand_8F_startup);
recovery_frames_8F = generate_sprite_frames(Spr_Boomhand_8F_recovery);
startup_frames_5L = generate_sprite_frames(Spr_Boomhand_5L_startup);
recovery_frames_5L = generate_sprite_frames(Spr_Boomhand_5L_recovery);
startup_frames_2L = generate_sprite_frames(Spr_Boomhand_2L_startup);
recovery_frames_2L = generate_sprite_frames(Spr_Boomhand_2L_recovery);
startup_frames_8L = generate_sprite_frames(Spr_Boomhand_8L_startup);
recovery_frames_8L = generate_sprite_frames(Spr_Boomhand_8L_recovery);
startup_frames_5S = generate_sprite_frames(Spr_Boomhand_5S_startup);
recovery_frames_5S = generate_sprite_frames(Spr_Boomhand_5S_recovery);
startup_frames_2S = generate_sprite_frames(Spr_Boomhand_2S_startup);
recovery_frames_2S = generate_sprite_frames(Spr_Boomhand_2S_recovery);
startup_frames_8S = generate_sprite_frames(Spr_Boomhand_8S_startup);
recovery_frames_8S = generate_sprite_frames(Spr_Boomhand_8S_recovery);
startup_frames_roar = generate_sprite_frames(Spr_Boomhand_Roar_startup);
recovery_frames_roar = generate_sprite_frames(Spr_Boomhand_Roar_recovery);
startup_frames_shockwave_punch = generate_sprite_frames(Spr_Boomhand_Shockwave_Punch_startup);
recovery_frames_shockwave_punch = generate_sprite_frames(Spr_Boomhand_Shockwave_Punch_recovery);
startup_frames_backstepBOOM = generate_sprite_frames(Spr_Boomhand_BackstepBOOM_startup);
recovery_frames_backstepBOOM = generate_sprite_frames(Spr_Boomhand_BackstepBOOM_recovery);
startup_frames_fistdive = generate_sprite_frames(Spr_Boomhand_Fistdive_startup);
recovery_frames_fistdive = generate_sprite_frames(Spr_Boomhand_Fistdive_recovery);
startup_frames_groundsmash = generate_sprite_frames(Spr_Boomhand_Groundsmash_startup);
recovery_frames_groundsmash = generate_sprite_frames(Spr_Boomhand_Groundsmash_recovery);
startup_frames_burrow = generate_sprite_frames(Spr_Boomhand_Burrow_startup);
recovery_frames_burrow = generate_sprite_frames(Spr_Boomhand_Burrow_recovery);
startup_frames_elbow = generate_sprite_frames(Spr_Boomhand_Elbow_startup);
recovery_frames_elbow = generate_sprite_frames(Spr_Boomhand_Elbow_recovery);
startup_frames_ULTRA = generate_sprite_frames(Spr_Boomhand_ULTRA_startup);
recovery_frames_ULTRA = generate_sprite_frames(Spr_Boomhand_ULTRA_recovery);
#endregion

// Boomhand stuff
move_list = Boomhand_Move_List;
roar_power = 0;
roar_power_decrease = 1/(60*8); // 1/(60* [100%>0% in seconds] )... Takes 8 sec to fully cooldown atm...
hook_charge = 0; // Actually not a hook tho...
max_charge_duration = 360; // Frames, 6 sec
ready_to_spawn_groundsmash_shockwave = false;
has_played_fart_sound = false;
spawn_fire_effect_in_front = true;

action_trigger = function(){
	shake_amount = 0;
	attack = noone; // For roar logic to work
	
	// Normal moves
	if(action == "8F"){
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_8F_hitbox);
		attack.initiate(self);
		attack2 = instance_create_depth(x, y, 0, Obj_Boomhand_8F_hitbox);
		attack2.initiate(self);
		attack2.image_xscale *= -1;
		
		sprite_index = Spr_Boomhand_8F_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_8F;
	}
	else if(action == "2F"){
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_2F_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Boomhand_2F_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_2F;
	}
	else if(action == "5F"){
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_5F_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Boomhand_5F_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_5F;
	}
	else if(action == "8L"){
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_8L_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Boomhand_8L_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_8L;
	}
	else if(action == "2L"){
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_2L_hitbox);
		attack.initiate(self);
		
		blink_h(-40*image_xscale, true);
		
		sprite_index = Spr_Boomhand_2L_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_2L;
	}
	else if(action == "5L"){
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_5L_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Boomhand_5L_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_5L;
	}
	else if(action == "8S"){
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_8S_hitbox);
		attack.initiate(self);
		
		v_velocity = -6;
		
		sprite_index = Spr_Boomhand_8S_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_8S;
	}
	else if(action == "2S"){
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_2S_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Boomhand_2S_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_2S;
	}
	else if(action == "5S"){
		// Start charge
		if(heavy_attack_hold && hook_charge == 0){
			action = "Hook Charge";
		}
		else{
			attack = instance_create_depth(x, y, 0, Obj_Boomhand_5S_hitbox);
			attack.initiate(self);
			// Buff hook based on hook_charge
			attack.damage += hook_charge*100;
			attack.hit_stun += hook_charge*4;
			attack.shake_amount += hook_charge*8;
			h_velocity = (6+hook_charge*24)*image_xscale;
			grip = 1.6;
			shake_amount = 0;
		
			sprite_index = Spr_Boomhand_5S_recovery;
			image_index = 0;
			recover_alarm = recovery_frames_5S;
		}
	}
	// Special moves
	else if(action == "Roar"){
		roar_power += 0.5;
		
		sprite_index = Spr_Boomhand_Roar_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_roar;
		audio_play_sound(Snd_Boomhand_Roar, 0, false);
		spawn_effect(x, y, 6, Eff_Splash, 1, +0.1, c_orange, 0, 0, 0.2);
	}
	else if(action == "Shockwave Punch"){
		attack = instance_create_depth(x+64*image_xscale, y, 0, Obj_Boomhand_Shockwave);
		attack.initiate(self);
		attack.h_velocity = 16*image_xscale;
		
		sprite_index = Spr_Boomhand_Shockwave_Punch_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_shockwave_punch;
	}
	else if(action == "BackstepBOOM"){
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_BackstepBOOM_hitbox);
		attack.initiate(self);
		
		h_velocity = 20*image_xscale;
		grip = 1.2;
		
		sprite_index = Spr_Boomhand_BackstepBOOM_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_backstepBOOM;
	}
	else if(action == "Fistdive"){
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_Fistdive_hitbox);
		attack.initiate(self);
		
		h_velocity = 12*image_xscale;
		v_velocity = 12;
		weight = 0.1;
		grip = 2;
		
		sprite_index = Spr_Boomhand_Fistdive_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_fistdive;
	}
	else if(action == "Groundsmash"){
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_Groundsmash_hitbox);
		attack.initiate(self);
		
		h_velocity = 0;
		v_velocity = 20;
		
		sprite_index = Spr_Boomhand_Groundsmash_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_groundsmash;
	}
	else if(action == "Burrow"){
		// Change sprite first for sake of collision checking with blink_h();
		// Otherwise you will teleport behind opponent since your sprite basically dont exist right now... 
		sprite_index = Spr_Boomhand_Burrow_recovery;
		image_index = 0;
		
		unborrow_distance = 112;
		blink_h(unborrow_distance*image_xscale, false);
		while(!ground_check() && unborrow_distance >= 0){
			x -= 8*image_xscale;
			unborrow_distance -= 8;
		}
		
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_Burrow_hitbox);
		attack.initiate(self);
		
		h_velocity = 2*image_xscale;
		v_velocity = -8;
		
		recover_alarm = recovery_frames_burrow;
	}
	// Meter moves
	else if(action == "Elbow"){
		blink_h(48*image_xscale, false);
		
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_Elbow_hitbox);
		attack.initiate(self);
		
		sprite_index = Spr_Boomhand_Elbow_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_elbow;
	}
	else if(action == "ULTRA"){
		meter -= 50;
		roar_power = 1;
		
		attack = instance_create_depth(x, y, 0, Obj_Boomhand_ULTRA_hitbox);
		attack.initiate(self);
		
		is_unstoppable = false;
		shake_amount = 0;
		
		sprite_index = Spr_Boomhand_ULTRA_recovery;
		image_index = 0;
		recover_alarm = recovery_frames_ULTRA;
		audio_stop_sound(Snd_Boomhand_ULTRA_startup);
		audio_play_sound(Snd_Boomhand_Scream, 0 ,false);
	}
	else{
		action = noone;
	}
	
	// Add roar power
	if(roar_power > 0 && attack != noone){
		attack.damage += attack.damage*roar_power;
	}
}