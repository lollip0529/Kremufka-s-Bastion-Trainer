# Check the bottom edge as we drain the wall. Edits can disconnect the flow.
fill ~-14 154 1006 ~-5 165 1024 air replace minecraft:lava
execute store success score #housing_deep kbt.settings run fill ~-14 153 1006 ~-5 153 1024 air replace minecraft:lava
execute if score #housing_deep kbt.settings matches 1 if score #bb_clean_fixed kbt.settings matches 1 run function kbt:arena/clear_housing_bounds
execute unless score #bb_clean_fixed kbt.settings matches 1 run function kbt:arena/clear_housing_lower
