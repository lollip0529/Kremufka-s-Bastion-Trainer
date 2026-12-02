scoreboard players set #rp_finishing kbt.settings 1
scoreboard players set #lava_requested_shift kbt.settings 0
execute if data storage kbt:route_practice job_record.recipe{bastion_shift:1b} run scoreboard players set #lava_requested_shift kbt.settings 1
execute if data storage kbt:route_practice job_record.recipe{bridge_z_shift:1b} run scoreboard players set #lava_requested_shift kbt.settings 2
execute if data storage kbt:route_practice job_record.recipe{bridge_x_shift:1b} run scoreboard players set #lava_requested_shift kbt.settings 3
execute if data storage kbt:route_practice job_record.layout{chunkborders_fixed:1b} run scoreboard players set #lava_requested_shift kbt.settings 3
function kbt:arena/lava_fix/schedule
scoreboard players operation #rp_wait kbt.settings = #lava_wait kbt.settings
scoreboard players add #rp_wait kbt.settings 1
