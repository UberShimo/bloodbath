// Cancel logic
if(other.index != index && !is_projectile && !is_final && is_initiated_by_character){
	spawner.can_cancel = true;
	// Hitfall logic
	if(hitfallable && spawner.platdrop_hold && !spawner.grounded){
		spawner.v_velocity = spawner.max_fall_speed;
		spawner.dash_pressed = 0; // Reset buffer so you wont try to parry when landing
	}
	// Reset input timer for CPU
	if(other.is_CPU && room != Dojo_Place){ // Dummy in Dojo does not know combos n stuff :) Cuz it fucks up his linear behaving.
		other.alarm[11] = 4;
	}
}