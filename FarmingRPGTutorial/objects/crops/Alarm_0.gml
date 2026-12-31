if(room == rm_farm) {
	if(instance_exists(obj_crop)){
		with(obj_crop){
			if(growthStage < maxGrowthStage){
				//First growth case
				var firstGrowth = 0;
				if(daysOld > 0){firstGrowth = 1;}
			
				growthStage = firstGrowth + (daysOld div growthStageDuration);
			} else {
				growthStage = maxGrowthStage;
				fullyGrown = true;
				alarm[1] = 1;
				}
		}
	}
}

alarm[0] = 10;