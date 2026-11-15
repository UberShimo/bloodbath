meter = 0; // Yeah this guy aint getting no meter...

event_inherited();

// Reset state
if(action == noone){
	HP = max_HP;
	if(!reset_combo){
		reset_combo = true;
		jump_pressed = buffer_duration;
		
		// Achievement check variables!!!
		katana_has_used_clone = false;
		baller_has_recalled_ball = false;
		claws_has_ring_dived = false;
		knife_has_hit_grenade = false;
		greatsword_has_hit_pillar = false;
	}
}

// ACTION!
if(action_button_pressed() && (action == noone || check_for_cancel())){
	save_current_state();
	
	if(grounded){
		face_closest_enemy();
	}
	reset_physics();
	
	if(light_attack_pressed){
		action = "F";
		shake_amount = launcher_shake_amount;
		sprite_index = Spr_Dojo_F_startup;
		image_index = 0;
		action_alarm = startup_frames_F;
	}
	else if(medium_attack_pressed){
		action = "L";
		sprite_index = Spr_Dojo_L_startup;
		image_index = 0;
		action_alarm = startup_frames_L;
	}
	else if(heavy_attack_pressed){
		action = "S";
		sprite_index = Spr_Dojo_S_startup;
		image_index = 0;
		action_alarm = startup_frames_S;
		if(is_doing_combo_loop){
			action_alarm = 4;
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

// Achievement updates
if(instance_exists(Obj_Dojo_Manager)){
	// Claws
	if(Obj_Dojo_Manager.student.action == "Dive"){
		claws_has_ring_dived = true;
	}
	// Batman
	else if(instance_number(Obj_Batman_Baseball) > 0){
		for(i = 0; i < instance_number(Obj_Batman_Baseball); i++){
			if(instance_find(Obj_Batman_Baseball, i).juggles >= 3){
				update_steam_achievement("BATMAN_LEARNED");
				global.batman_learned = true;
			}
		}
	}
	// Bow
	else if(instance_number(Obj_Bow_Arrow) > 0){
		for(i = 0; i < instance_number(Obj_Bow_Arrow); i++){
			if(instance_find(Obj_Bow_Arrow, i).has_hit_boomerang){
				update_steam_achievement("BOW_LEARNED");
				global.bow_learned = true;
			}
		}
	}
	// Shield
	else if(Obj_Dojo_Manager.student.object_index == Obj_Shield){
		if(Obj_Dojo_Manager.student.get_velocity() > 16){
			update_steam_achievement("SHIELD_LEARNED");
			global.shield_learned = true;
		}
	}
}

// Rapier stab achievement shit
if(rapier_1_sec_countdown > 0){
	rapier_1_sec_countdown -= 1;
}

if(is_doing_combo_loop){
	jump_pressed = 0;
	if(Obj_Dojo_Manager.student.x > x+8){
		Obj_Dojo_Manager.student.x -= 2*logic_time;
	}
	else if(Obj_Dojo_Manager.student.x < x-8){
		Obj_Dojo_Manager.student.x += 2*logic_time;
	}
}