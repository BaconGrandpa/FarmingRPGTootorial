function respawn_crop(grid_x, grid_y, crop_type, days_old){
	
	var xx = grid_x*cellSize;
	var yy = grid_y*cellSize;
	
	//Create the instance
	var inst = instance_create_layer(xx+(cellSize/2), yy+(cellSize/2), "Instances", obj_crop)
	ds_crops_instances[# grid_x, grid_y] = inst;
	show_debug_message("Respawned a" + ds_crops_types[# 2, crop_type]);
	

	//Give crop its characteristics
	with(inst){
		cropType = crop_type;
		daysOld = days_old;
		growthStageDuration = crops.ds_crops_types[# 0, cropType];
	}
	
	return inst;
}

