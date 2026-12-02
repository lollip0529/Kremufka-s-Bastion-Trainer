scoreboard players set #rp_origin_x kbt.settings 0
scoreboard players set #rp_origin_z kbt.settings 0
execute if data storage kbt:route_practice route.recipe{bastion_shift:1b} run function kbt:routes/practice/origin/first_shift
execute if data storage kbt:route_practice route{bastion:2} if data storage kbt:route_practice route.recipe{housing_shift:1b} run function kbt:routes/practice/origin/first_shift
execute if data storage kbt:route_practice route.layout{chunkborders_fixed:1b} run function kbt:routes/practice/origin/first_shift
execute if data storage kbt:route_practice route{bastion:0} if data storage kbt:route_practice route.recipe{bridge_z_shift:1b} run scoreboard players set #rp_origin_z kbt.settings 9
execute if data storage kbt:route_practice route{bastion:0} if data storage kbt:route_practice route.recipe{bridge_x_shift:1b} run scoreboard players set #rp_origin_x kbt.settings 9
execute if data storage kbt:route_practice route{bastion:1} if data storage kbt:route_practice route.recipe{treasure_shift:1b} run scoreboard players set #rp_origin_x kbt.settings 9
execute if data storage kbt:route_practice route{bastion:3} if data storage kbt:route_practice route.recipe{stables_shift:1b} run function kbt:routes/practice/origin/diagonal_shift
execute if data storage kbt:route_practice route.layout{chunkborders_fixed:1b} if data storage kbt:route_practice route{bastion:0} run function kbt:routes/practice/origin/diagonal_shift
execute if data storage kbt:route_practice route.layout{chunkborders_fixed:1b} if data storage kbt:route_practice route{bastion:1} run scoreboard players set #rp_origin_x kbt.settings 9
execute if data storage kbt:route_practice route.layout{chunkborders_fixed:1b} if data storage kbt:route_practice route{bastion:3} run function kbt:routes/practice/origin/diagonal_shift
