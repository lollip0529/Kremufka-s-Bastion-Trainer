scoreboard players set #fw_start_ok kbt.settings 0
execute if block ~ ~ ~ #kbt:fake_warp/passable if block ~ ~1 ~ #kbt:fake_warp/passable if block ~ ~-1 ~ #kbt:fake_warp/support run scoreboard players set #fw_start_ok kbt.settings 1
execute if score #fw_start_ok kbt.settings matches 1 run function kbt:fake_warp/decide
execute if score #fw_start_ok kbt.settings matches 0 if block ~ ~ ~ #kbt:fake_warp/passable if block ~ ~-1 ~ #kbt:fake_warp/passable if block ~ ~-2 ~ #kbt:fake_warp/support run scoreboard players set #fw_start_ok kbt.settings 2
execute if score #fw_start_ok kbt.settings matches 2 run scoreboard players remove #fw_sy kbt.settings 1
execute if score #fw_start_ok kbt.settings matches 2 positioned ~ ~-1 ~ run function kbt:fake_warp/decide
execute if score #fw_start_ok kbt.settings matches 0 run function kbt:fake_warp/mob_done
