if(!planting) exit;

var cs = cellSize;
var gx = (mx div cs);
var gy = (my div cs);



var c = c_red;
if (variable_instance_exists(id, "ds_crops_instances")
    and ds_exists(ds_crops_instances, ds_type_grid)
    and gx >= 0 and gy >= 0
    and gx < ds_grid_width(ds_crops_instances)
    and gy < ds_grid_height(ds_crops_instances))
{
    var cell = ds_crops_instances[# gx, gy];
    if (cell == 0) {
        var lay_id = layer_get_id("tile_soil");
        if (lay_id != -1) {
            var map_id = layer_tilemap_get_id(lay_id);
            if (tilemap_get_at_pixel(map_id, mx, my) > 0) c = c_lime;
        }
    }
}

xx = gx*cs;
yy = gy*cs;

//Draw a rectangle red or green
draw_rectangle_colour(xx, yy, xx+cs, yy+cs, c, c, c, c, true)

//Draw the crop to be planted
draw_sprite(spr_crops_picked, selectCrop, xx+(cs/2), yy+(cs/2));
