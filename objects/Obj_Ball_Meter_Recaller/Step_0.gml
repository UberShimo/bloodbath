event_inherited();

// For safety
if(!instance_exists(ball)){
	instance_destroy();
}

action_alarm -= logic_time;

if(action_alarm <= 0){
	ball.is_returning = true;
	ball_dir = point_direction(x, y, ball.x, ball.y);
	eff_min_angle = ball_dir-45;
	eff_max_angle = ball_dir+45;
	spawn_effect(ball.x, ball.y, 5, Eff_Splash, 1, 0.1, c_lime, 0, 0.25, 0.3, eff_min_angle, eff_max_angle);
	ball.replace_ball();
	// Achievement update
	if(instance_exists(Obj_Immortal_Dummy)){
		Obj_Immortal_Dummy.baller_has_recalled_ball = true;
	}
	instance_destroy();
}