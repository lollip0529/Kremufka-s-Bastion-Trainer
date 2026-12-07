execute store result score #fw_gx kbt.settings run data get entity @s Pos[0]
scoreboard players operation #fw_gy kbt.settings = #fw_ty kbt.settings
execute store result score #fw_gz kbt.settings run data get entity @s Pos[2]
scoreboard players set #fw_decided kbt.settings 1
scoreboard players set #fw_goal_found kbt.settings 1
