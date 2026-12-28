function instance_create_crop(_x, _y, _crop_type){

	var cs = crops.cellSize
	var gx = _x div cs;
	var gy = _y div cs;
	var i_grid = crops.ds_crops_instances;
	var cell = i_grid[# gx, gy];

	if(cell == 0) {

		var xx = gx*cs;
		var yy = gy*cs;

		//Check for soil
		var lay_id = layer_get_id("tile_soil");
		var map_id = layer_tilemap_get_id(lay_id);
		var data = tilemap_get_at_pixel(map_id, _x, _y);

		if(data == 0) {
			show_debug_message("there is no soil.");
			return false;
		} else {
			show_debug_message("there is soil here.");
		}
	

		//Create the instance
		var inst = instance_create_layer(xx+(cs/2), yy+(cs/2), "Instances", obj_crop);
		i_grid[# gx, gy] = inst;

		//Give the crop its characteristics
		with(inst){
			cropType = _crop_type;
			growthStageDuration = crops.ds_crops_types[# 0, cropType];
		}

		return inst;
	} else {
		show_debug_message("There is already something there.");
		return false;
		}
}