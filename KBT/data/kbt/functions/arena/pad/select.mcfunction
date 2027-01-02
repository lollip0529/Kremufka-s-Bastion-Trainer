scoreboard players set #pad_wanted kbt.settings 0
execute if score #gp_generation kbt.settings matches 1 if score #gp_loading kbt.settings matches 2 if score #gp_pad_ready kbt.settings matches 1 if score #run_floor kbt.settings matches 2 run scoreboard players set #pad_wanted kbt.settings 1
execute if score #pad_wanted kbt.settings matches 1 unless score #pad_owned kbt.settings matches 1 run function kbt:arena/pad/claim
execute if score #gp_generation kbt.settings matches 1 if score #gp_loading kbt.settings matches 2 if score #gp_lava_ready kbt.settings matches 1 if score #run_floor kbt.settings matches 1 run scoreboard players set #pad_wanted kbt.settings 2
execute if score #pad_wanted kbt.settings matches 2 unless score #lava_owned kbt.settings matches 1 run function kbt:arena/pad/lava/claim
execute unless score #arena_pad kbt.settings = #pad_wanted kbt.settings run function kbt:arena/pad/swap
