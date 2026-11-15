event_inherited();

damage = 0; // Velocity determines damage
hit_stun = 8;
hit_push = 0;
freeze_duration = global.light_freeze_duration;
shake_impact = global.heavy_shake_impact;
h_launch = 0;
v_launch = 0;

is_active = false;
is_projectile = true;
is_launcher = true;
collision_check_with_distance = false;
weight = 0.4;
original_weight = weight;

swing_sound = Snd_NOTHING;
hit_sound = Snd_Crack;

// Ball things
is_returning = false;
hitbox_list = ds_list_create();
max_velocity = 16;
reset_physics_alarm = 0;
cant_hurt_alarm = 0;
has_aquired_spawner_outline_color = false;
recaller = noone;

collide = function(){
	if(!is_returning){
		// Effect
		if(is_active){
			spawn_effect(x, y, 8, Eff_Spark, 1, 0.1, c_white, 0.5, 1, 0, -30, 210);
			audio_play_sound(Snd_Knack, 0, false);
		}
		h_velocity = 0;
		v_velocity = 0;
	}
	// Go through collision if it is returning to Baller!
	else{
		move_step();
	}
}

// Used for switching out ball so it can hurt again since same "attack" cant hurt enemy multiple times.
replace_ball = function(){
	new_ball = instance_create_depth(x, y, depth, Obj_Baller_Ball);
	new_ball.initiate(spawner);
	new_ball.h_velocity = h_velocity;
	new_ball.v_velocity = v_velocity;
	new_ball.weight = weight;
	new_ball.cant_hurt_alarm = cant_hurt_alarm;
	new_ball.is_returning = is_returning;
	new_ball.reset_physics_alarm = reset_physics_alarm;
	new_ball.hitbox_list = hitbox_list;
	spawner.ball = new_ball;
	if(instance_exists(recaller)){
		new_ball.recaller = recaller;
		recaller.ball = new_ball;
	}
	instance_destroy();
}