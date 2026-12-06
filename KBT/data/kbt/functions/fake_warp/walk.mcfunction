kill @e[type=minecraft:armor_stand,tag=kbt.fw_node]
scoreboard players set #fw_range kbt.settings 161
function kbt:fake_warp/random
scoreboard players remove #fw_remaining kbt.settings 40
scoreboard players operation #fw_remaining kbt.settings -= #fw_random kbt.settings
execute if score #fw_remaining kbt.settings matches ..0 run function kbt:fake_warp/mob_done
execute if score #fw_remaining kbt.settings matches 1.. align xyz positioned ~0.5 ~ ~0.5 if block ~ ~ ~ #kbt:fake_warp/passable if block ~ ~1 ~ #kbt:fake_warp/passable if block ~ ~-1 ~ #kbt:fake_warp/support run function kbt:fake_warp/goal
