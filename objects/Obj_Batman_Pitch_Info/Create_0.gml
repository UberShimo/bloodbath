hitbox = Obj_Batman_Baseball;

event_inherited();

startup = generate_sprite_frames(Spr_Batman_Pitch_startup);
recovery = generate_sprite_frames(Spr_Batman_Pitch_recovery);
air_ok = false;
air_only = false;
hold_ok = true;
info = "Pitch a ball that can be hit\nto add damage to it.\nHold to pitch higher!\nCan cancel into  itself.";
movement_input = Spr_DF;
button_input = Spr_L;
image = Spr_Batman_Pitch_recovery;
extra_image = Spr_Baseball;
extra_image_x = 24;
extra_image_y = -32;
frame = 0;