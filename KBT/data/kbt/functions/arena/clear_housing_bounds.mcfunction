# An uninterrupted spill must cross a face of this box to reach the wider reset.
execute store success score #housing_wide kbt.settings run fill ~-21 129 1000 ~-21 152 1029 air replace minecraft:lava
execute if score #housing_wide kbt.settings matches 0 store success score #housing_wide kbt.settings run fill ~-20 129 1000 ~-1 152 1000 air replace minecraft:lava
execute if score #housing_wide kbt.settings matches 0 store success score #housing_wide kbt.settings run fill ~-20 129 1029 ~-1 152 1029 air replace minecraft:lava
execute if score #housing_wide kbt.settings matches 0 store success score #housing_wide kbt.settings run fill ~-1 129 1001 ~-1 136 1028 air replace minecraft:lava
execute if score #housing_wide kbt.settings matches 0 store success score #housing_wide kbt.settings run fill ~-1 138 1001 ~-1 150 1028 air replace minecraft:lava
execute if score #housing_wide kbt.settings matches 0 store success score #housing_wide kbt.settings run fill ~-1 152 1001 ~-1 152 1028 air replace minecraft:lava
execute if score #housing_wide kbt.settings matches 0 positioned ~-1 137 1001 run function kbt:arena/clear_housing_edge
execute if score #housing_wide kbt.settings matches 0 positioned ~-1 151 1001 run function kbt:arena/clear_housing_edge
execute if score #housing_wide kbt.settings matches 1 run function kbt:arena/clear_housing_lower
execute if score #housing_wide kbt.settings matches 0 run function kbt:arena/clear_housing_core
