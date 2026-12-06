hitbox = Obj_Batman_Superball;

event_inherited();

startup = generate_sprite_frames(Spr_Batman_Pitch_startup);
recovery = generate_sprite_frames(Spr_Batman_Pitch_recovery);
air_ok = false;
air_only = false;
hold_ok = true;
info = "Pitch a ball that bounces!\nHold to pitch higher!\nCan cancel into  itself.";
button_input = Spr_M_L;
image = Spr_Batman_Pitch_recovery;
extra_image = Spr_Baseball;
extra_image_x = 24;
extra_image_y = -32;
extra_image_color = c_lime;
frame = 0;
meter_cost = 40;