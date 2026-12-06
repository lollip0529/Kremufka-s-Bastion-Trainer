scoreboard players set #fw_range kbt.settings 13
function kbt:fake_warp/random
execute store result score #fw_gx kbt.settings run data get entity @s Pos[0]
scoreboard players operation #fw_gx kbt.settings += #fw_random kbt.settings
scoreboard players remove #fw_gx kbt.settings 6
function kbt:fake_warp/random
execute store result score #fw_gz kbt.settings run data get entity @s Pos[2]
scoreboard players operation #fw_gz kbt.settings += #fw_random kbt.settings
scoreboard players remove #fw_gz kbt.settings 6
execute store result score #fw_gy kbt.settings run data get entity @s Pos[1]
scoreboard players add #fw_gy kbt.settings 2
execute store result entity @e[tag=kbt.fw_goal,limit=1] Pos[0] double 1 run scoreboard players get #fw_gx kbt.settings
execute store result entity @e[tag=kbt.fw_goal,limit=1] Pos[1] double 1 run scoreboard players get #fw_gy kbt.settings
execute store result entity @e[tag=kbt.fw_goal,limit=1] Pos[2] double 1 run scoreboard players get #fw_gz kbt.settings
execute as @e[tag=kbt.fw_goal,limit=1] at @s run tp @s ~0.5 ~ ~0.5
scoreboard players set #fw_goal_found kbt.settings 0
execute at @e[tag=kbt.fw_goal,limit=1] run function kbt:fake_warp/goal_column
execute if score #fw_goal_found kbt.settings matches 1 run function kbt:fake_warp/root
