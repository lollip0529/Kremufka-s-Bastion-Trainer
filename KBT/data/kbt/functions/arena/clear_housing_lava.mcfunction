# An undisturbed spill stays in these boxes for every layout. Edits can send it elsewhere.
execute if score #bb_clean_fixed kbt.settings matches 1 run fill ~-15 153 1013 ~-8 174 1021 air replace minecraft:lava
execute if score #bb_clean_fixed kbt.settings matches 1 run fill ~-22 130 1011 ~-7 152 1023 air replace minecraft:lava
execute if score #bb_clean_fixed kbt.settings matches 1 run fill ~-6 130 1013 ~-6 152 1023 air replace minecraft:lava
execute if score #bb_clean_fixed kbt.settings matches 1 run fill ~-22 129 1009 ~-1 129 1027 air replace minecraft:lava
execute unless score #bb_clean_fixed kbt.settings matches 1 run function kbt:arena/clear_housing_lower
