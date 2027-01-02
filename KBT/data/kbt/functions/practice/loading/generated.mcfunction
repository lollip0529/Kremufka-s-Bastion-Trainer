scoreboard players set #gp_slice kbt.settings 0
scoreboard players set #gp_piglins_off kbt.settings 0
scoreboard players set #gp_generation kbt.settings 0

# Only a delayed start needs a second settings snapshot.
scoreboard players set #gp_defer kbt.settings 0
execute if score #lava_wait kbt.settings matches 1.. run scoreboard players set #gp_defer kbt.settings 1
execute unless score #gp_replay kbt.settings matches 1 if score #fake_warp kbt.settings matches 1..3 run scoreboard players set #gp_defer kbt.settings 1
execute if score #gp_defer kbt.settings matches 1 run function kbt:practice/loading/defer
execute if score #lava_wait kbt.settings matches 1.. run scoreboard players set #gp_loading kbt.settings 3
execute if score #gp_loading kbt.settings matches 3 run function kbt:practice/loading/progress
execute if score #gp_loading kbt.settings matches 3 run schedule function kbt:practice/loading/tick 1t replace
execute unless score #gp_loading kbt.settings matches 3 run function kbt:practice/loading/finish
