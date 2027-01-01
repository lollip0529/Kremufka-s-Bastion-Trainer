execute if score #run_housing_lava kbt.settings matches 1 run setblock ~-11 165 1011 minecraft:lava[level=0]
execute if score #run_housing_lava kbt.settings matches 0 if block ~-11 165 1011 minecraft:lava run setblock ~-11 165 1011 minecraft:air
