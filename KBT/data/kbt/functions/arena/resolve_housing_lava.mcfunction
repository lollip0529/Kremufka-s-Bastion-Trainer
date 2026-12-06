scoreboard players operation #run_housing_lava kbt.settings = #housing_lava kbt.settings
execute if score #housing_lava kbt.settings matches 2 run scoreboard players set #run_housing_lava kbt.settings 0
execute if score #housing_lava kbt.settings matches 2 if predicate kbt:random_half run scoreboard players set #run_housing_lava kbt.settings 1
