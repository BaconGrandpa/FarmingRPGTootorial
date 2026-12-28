
moveCam = keyboard_check(ord("C"));

var player_inst = instance_find(obj_player, 0);

	if(moveCam){
		//Move camera independent of player
		x += (keyboard_check(vk_right) - keyboard_check(vk_left))*6;
		y += (keyboard_check(vk_down) - keyboard_check(vk_up))*6;
	} else {
		//Move camera with player
		x = clamp(x, following.x - h_border, following.x + h_border);
		y = clamp(y, following.y - v_border, following.y + v_border);
		}