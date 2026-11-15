event_inherited();

if(is_returning){
	spd = 12;
	dir = point_direction(x, y, spawner.x, spawner.y);
	h_velocity = lengthdir_x(spd, dir);
	v_velocity = lengthdir_y(spd, dir);
}

vel = get_velocity();
// Hurting ball
if(vel > 1 && cant_hurt_alarm <= 0){
	is_active = true;
	index = spawner.index;
	damage = vel*1.2;
	if(is_returning){
		damage *= 0.5;
	}
	
	// Slow the ball down
	if(vel > max_velocity){
		dir = point_direction(0, 0, h_velocity, v_velocity);
		h_velocity = lengthdir_x(max_velocity, dir);
		v_velocity = lengthdir_y(max_velocity, dir);
	}
	// Make proper stats
	hit_push = abs(h_velocity/2);
	h_launch = abs(h_velocity/2);
	v_launch = v_velocity/2;
	
	// Create effect
	if(effect_counter >= 1){
		instance_create_depth(x, y, depth, Eff_Baller_Ball);
	}
}
// Harmless ball. Lets create a new one so it can hurt again!
else if(is_active){
	replace_ball();
}

// Cant hurt alarm
if(cant_hurt_alarm > 0){
	cant_hurt_alarm -= logic_time;
	if(cant_hurt_alarm <= 0){
		cant_hurt_alarm = 0;
	}
}

// Reset physics
if(reset_physics_alarm > 0){
	reset_physics_alarm -= logic_time;
	if(reset_physics_alarm <= 0){
		weight = original_weight;
	}
}

// Turn invisible if Baller is invisible
visible = spawner.visible;

// Aquire spawner outline color
if(instance_exists(spawner) && !has_aquired_spawner_outline_color){
	outline_color = spawner.outline_color;
	has_aquired_spawner_outline_color = true;
}

// Dissapear if spawner dont exist obviously...
if(!instance_exists(spawner)){
	instance_destroy();
}

// Rotate ball
if(!is_returning){
	image_angle += -h_velocity*0.5*logic_time;
}