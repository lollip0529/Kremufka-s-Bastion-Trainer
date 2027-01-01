scoreboard players set max bastion.rng 2
function bastionbuilder:internal/utils/rng/new_int
execute if score out bastion.rng matches 1 run function bastionbuilder:internal/place/bridge/legs/leg_0/rot_0
execute if score out bastion.rng matches 2 run function bastionbuilder:internal/place/bridge/legs/leg_1/rot_0
execute if score #run_floor kbt.settings matches 2 if score #bb_cur_var bastion.temp matches 0 run fill ~ ~16 ~2 ~ ~17 ~2 netherrack replace minecraft:air
execute if score #run_floor kbt.settings matches 2 if score #bb_cur_var bastion.temp matches 1 run fill ~ ~6 ~2 ~ ~7 ~2 netherrack replace minecraft:air
