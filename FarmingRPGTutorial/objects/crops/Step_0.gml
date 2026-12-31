if(instance_exists(obj_player)){
x = obj_player.x;
y = obj_player.y;
image_speed = 0;
}

#region planting
if(keyboard_check_pressed(ord("P"))) {planting = !planting }

if(planting) {
	mx = mouse_x;
	my = mouse_y;
	
	if(mouse_wheel_up() ) selectCrop += 1;
	if(mouse_wheel_down() ) selectCrop -= 1;
	
	if(selectCrop > sprite_get_number(spr_crops_picked)-1) {selectCrop = 0}
	else if(selectCrop < 0) {selectCrop = sprite_get_number(spr_crops_picked)-1; }
	if(mouse_check_button_pressed(mb_left)){
			instance_create_crop (mx, my, selectCrop);
	}
}
#endregion

