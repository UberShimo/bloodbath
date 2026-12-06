
// Fix some wierd startup canceling on stance moves
if(action == "Earth Start" || action == "Ocean Start"){
	can_cancel = false; 
}

event_inherited();


// ACTION!
if(action_button_pressed() && (action == noone || check_for_cancel())){
	save_current_state();
	
	if(grounded){
		face_closest_enemy();
	}
	reset_physics();
	
	if(meter_hold){
		if(meter >= 100 && grounded && heavy_attack_pressed){
			action = "ULTRA";
			meter -= 50;
			ULTRA_hold_charge = 0;
			is_holding_ULTRA = false;
			is_initiating_ULTRA = true;
			
			sprite_index = Spr_Greatsword_ULTRA_startup;
			image_index = 0;
			global.game_time = 0.25;
			action_alarm = startup_frames_ULTRA-1; // -1 needed to make animation not snap back to frame 0 for some reason...
			Obj_Match_Manager.global_time_reset_alarm = action_alarm*4;
		}
		else if(meter >= 15 && medium_attack_pressed && grounded){
			meter -= 15;
			action = "Wavekick";
			sprite_index = Spr_Greatsword_Wavekick_startup;
			image_index = 0;
			action_alarm = startup_frames_wavekick;
		}
		else if(light_attack_pressed){
			action = "Grab";
			sprite_index = Spr_Greatsword_Grab_startup;
			image_index = 0;
			action_alarm = startup_frames_grab;
		}
		else{
			meter_shake = meter_shake_amount;
			audio_play_sound(Snd_Bzz, 0, false);
		}
	}
	else if(light_attack_pressed){
		if(diagonal_input_hold && grounded){
			if(right_pressed){
				image_xscale = object_scale;
			}
			else{
				image_xscale = -object_scale;
			}
			action = "Stomp";
			pillar_distance = 60;
			sprite_index = Spr_Greatsword_Stomp_startup;
			image_index = 0;
			action_alarm = startup_frames_stomp;
		}
		else if(!grounded){
			action = "8F";
			sprite_index = Spr_Greatsword_8F_startup;
			image_index = 0;
			action_alarm = startup_frames_8F;
		}
		else if(down_right_pressed || down_left_pressed){
			if(down_right_pressed){
				h_velocity = 4;
			}
			else{
				h_velocity = -4;
			}
			action = "Earth Start";
			grip = 0.2;
			is_parrying = true;
			shake_amount = 2;
			
			sprite_index = Spr_Greatsword_Earth_startup;
			image_index = 0;
			action_alarm = startup_frames_earth;
		}
		else if(down_hold){
			action = "2F";
			sprite_index = Spr_Greatsword_2F_startup;
			image_index = 0;
			action_alarm = startup_frames_2F;
		}
		else{
			action = "5F";
			sprite_index = Spr_Greatsword_5F_startup;
			image_index = 0;
			action_alarm = startup_frames_5F;
		}
	}
	else if(medium_attack_pressed){
		if(diagonal_input_hold && grounded){
			if(right_pressed){
				image_xscale = object_scale;
			}
			else{
				image_xscale = -object_scale;
			}
			action = "Stomp";
			pillar_distance = 120;
			sprite_index = Spr_Greatsword_Stomp_startup;
			image_index = 0;
			action_alarm = startup_frames_stomp;
		}
		else if(!grounded){
			action = "5L";
			is_unstable = true;
			sprite_index = Spr_Greatsword_5L_startup;
			image_index = 0;
			action_alarm = startup_frames_5L;
		}
		else if(down_right_pressed || down_left_pressed){
			if(down_right_pressed){
				image_xscale = object_scale;
			}
			else{
				image_xscale = -object_scale;
			}
			action = "Ocean Start";
			grip = 0.4;
			h_velocity = 8*image_xscale;
			sprite_index = Spr_Greatsword_Ocean_startup;
			image_index = 0;
			action_alarm = startup_frames_ocean;
		}
		else if(down_hold){
			action = "2L";
			sprite_index = Spr_Greatsword_2L_startup;
			image_index = 0;
			action_alarm = startup_frames_2L;
		}
		else{
			action = "5L";
			h_velocity += 4*image_xscale;
			sprite_index = Spr_Greatsword_5L_startup;
			image_index = 0;
			action_alarm = startup_frames_5L;
		}
	}
	else if(heavy_attack_pressed){
		if(diagonal_input_hold && grounded){
			if(right_pressed){
				image_xscale = object_scale;
			}
			else{
				image_xscale = -object_scale;
			}
			action = "Stomp";
			pillar_distance = 180;
			sprite_index = Spr_Greatsword_Stomp_startup;
			image_index = 0;
			action_alarm = startup_frames_stomp;
		}
		else if(!grounded){
			action = "8S";
			sprite_index = Spr_Greatsword_8S_startup;
			image_index = 0;
			action_alarm = startup_frames_8S;
		}
		else if(down_right_pressed || down_left_pressed){
			if(down_right_pressed){
				image_xscale = object_scale;
			}
			else{
				image_xscale = -object_scale;
			}
			action = "Sword Dunk";
			shake_amount = launcher_shake_amount;
			h_velocity += 3*image_xscale;
			grip = 0.2;
			sprite_index = Spr_Greatsword_Sword_Dunk_startup;
			image_index = 0;
			action_alarm = startup_frames_sword_dunk;
		}
		else if(down_hold){
			action = "2S";
			shake_amount = launcher_shake_amount;
			h_velocity = 4*image_xscale;
			grip = 0.1;
			sprite_index = Spr_Greatsword_2S_startup;
			image_index = 0;
			action_alarm = startup_frames_2S;
		}
		else{
			action = "5S";
			shake_amount = launcher_shake_amount;
			sprite_index = Spr_Greatsword_5S_startup;
			image_index = 0;
			action_alarm = startup_frames_5S;
		}
	}
	reset_buffers();
	
	if(doing_action_by_canceling){
		if(action == last_action){
			cancel_the_cancel();
		}
		else{
			do_cancel();
		}
	}
	// Gotta reset this shit
	doing_action_by_canceling = false;
}
// Ughhhh stances...
else if(action == "Earth"){
	if(light_attack_pressed){
		action = "Earth F";
		sprite_index = Spr_Greatsword_Earth_F_startup;
		image_index = 0;
		action_alarm = startup_frames_earth_f;
		recover_alarm = 0;
	}
	else if(medium_attack_pressed){
		action = "Earth L";
		sprite_index = Spr_Greatsword_Earth_L_startup;
		image_index = 0;
		action_alarm = startup_frames_earth_l;
		recover_alarm = 0;
	}
	else if(heavy_attack_pressed){
		action = "Earth S";
		sprite_index = Spr_Greatsword_Earth_S_startup;
		image_index = 0;
		action_alarm = startup_frames_earth_s;
		recover_alarm = 0;
	}
	reset_buffers();
}
else if(action == "Ocean"){
	if(light_attack_pressed){
		action = "Ocean F";
		sprite_index = Spr_Greatsword_Ocean_F_startup;
		image_index = 0;
		action_alarm = startup_frames_ocean_f;
		recover_alarm = 0;
	}
	else if(medium_attack_pressed){
		action = "Ocean L";
		sprite_index = Spr_Greatsword_Ocean_L_startup;
		image_index = 0;
		action_alarm = startup_frames_ocean_l;
		recover_alarm = 0;
	}
	else if(heavy_attack_pressed){
		action = "Ocean S";
		sprite_index = Spr_Greatsword_Ocean_S_startup;
		image_index = 0;
		action_alarm = startup_frames_ocean_s;
		recover_alarm = 0;
	}
	reset_buffers();
}

if(is_holding_ULTRA){
	ULTRA_hold_charge += logic_time;
	meter -= 50/(ULTRA_hold_max);
	
	if(!heavy_attack_hold || ULTRA_hold_charge >= ULTRA_hold_max){
		is_holding_ULTRA = false;
		action_alarm = 4;
	}
}