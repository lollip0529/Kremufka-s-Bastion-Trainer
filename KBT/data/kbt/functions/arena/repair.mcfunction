# Up to four adjacent player cells and ten extra blocks of reach on either side.
scoreboard players set #repair_done kbt.settings 0
scoreboard players operation #buried_x kbt.settings = #buried_max_x kbt.settings
scoreboard players operation #buried_x kbt.settings -= #buried_min_x kbt.settings
scoreboard players operation #buried_y kbt.settings = #buried_max_y kbt.settings
scoreboard players operation #buried_y kbt.settings -= #buried_min_y kbt.settings
scoreboard players operation #buried_z kbt.settings = #buried_max_z kbt.settings
scoreboard players operation #buried_z kbt.settings -= #buried_min_z kbt.settings
execute if score #buried_x kbt.settings matches 0..3 if score #buried_y kbt.settings matches 0..3 if score #buried_z kbt.settings matches 0..3 run function kbt:arena/repair_near
execute if score #repair_done kbt.settings matches 0 run function kbt:arena/buried/refill_touched
