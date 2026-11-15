hitbox = Obj_Baller_Ball_hitbox;

event_inherited();

startup = generate_sprite_frames(Spr_Baller_5S_startup);
startup = generate_sprite_frames(Spr_Baller_5S_recovery);
air_ok = false;
air_only = false;
hold_ok = true;
info = "Throw BALL if you have it.\nHold attack button to throw harder.\nHolding forward or backward\nchanges trajectory.";
movement_input = Spr_EMPTY;
button_input = Spr_H;
image = Spr_Baller_5S_recovery;
extra_image = Spr_Baller_Ball;
extra_image_x = 32;
extra_image_y = -16;
frame = 1;

is_final = true;