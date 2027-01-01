# Normalize the tracked positions to the builder origin, including legacy shifts.
scoreboard players operation #fix_min_x kbt.settings = #buried_min_x kbt.settings
scoreboard players operation #fix_min_y kbt.settings = #buried_min_y kbt.settings
scoreboard players operation #fix_min_z kbt.settings = #buried_min_z kbt.settings
scoreboard players operation #fix_max_x kbt.settings = #buried_max_x kbt.settings
scoreboard players operation #fix_max_y kbt.settings = #buried_max_y kbt.settings
scoreboard players operation #fix_max_z kbt.settings = #buried_max_z kbt.settings
execute if score #gen_shift kbt.settings matches 3..4 run scoreboard players set #fix_origin kbt.settings 991
execute if score #gen_shift kbt.settings matches 1..2 run scoreboard players set #fix_origin kbt.settings 992
execute if score #gen_shift kbt.settings matches 0 run scoreboard players set #fix_origin kbt.settings 1000
scoreboard players operation #fix_min_x kbt.settings -= #fix_origin kbt.settings
scoreboard players operation #fix_max_x kbt.settings -= #fix_origin kbt.settings
execute if score #gen_shift kbt.settings matches 2..3 run scoreboard players set #fix_origin kbt.settings 991
execute if score #gen_shift kbt.settings matches 1 run scoreboard players set #fix_origin kbt.settings 992
execute if score #gen_shift kbt.settings matches 0 run scoreboard players set #fix_origin kbt.settings 1000
execute if score #gen_shift kbt.settings matches 4 run scoreboard players set #fix_origin kbt.settings 992
scoreboard players operation #fix_min_z kbt.settings -= #fix_origin kbt.settings
scoreboard players operation #fix_max_z kbt.settings -= #fix_origin kbt.settings
scoreboard players set #fix_inside kbt.settings 0
execute if score #gen_shift kbt.settings matches 0..4 if score #fix_min_x kbt.settings matches -38.. if score #fix_max_x kbt.settings matches ..45 if score #fix_min_z kbt.settings matches -38.. if score #fix_max_z kbt.settings matches ..45 if score #fix_max_y kbt.settings matches ..197 run scoreboard players set #fix_inside kbt.settings 1
execute if score #fix_inside kbt.settings matches 1 if score #gen_shift kbt.settings matches 0 positioned ~ 0 1000 run function kbt:arena/buried/repair_same_here
execute if score #fix_inside kbt.settings matches 1 if score #gen_shift kbt.settings matches 1 positioned ~-8 0 992 run function kbt:arena/buried/repair_same_here
execute if score #fix_inside kbt.settings matches 1 if score #gen_shift kbt.settings matches 2 positioned ~-8 0 991 run function kbt:arena/buried/repair_same_here
execute if score #fix_inside kbt.settings matches 1 if score #gen_shift kbt.settings matches 3 positioned ~-9 0 991 run function kbt:arena/buried/repair_same_here
execute if score #fix_inside kbt.settings matches 1 if score #gen_shift kbt.settings matches 4 positioned ~-9 0 992 run function kbt:arena/buried/repair_same_here
execute unless score #fix_inside kbt.settings matches 1 run function kbt:arena/repair
