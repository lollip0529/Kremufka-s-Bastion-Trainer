execute store result score #fw_sx kbt.settings run data get entity @s Pos[0]
execute store result score #fw_sy kbt.settings run data get entity @s Pos[1] 2
scoreboard players add #fw_sy kbt.settings 1
scoreboard players operation #fw_sy kbt.settings /= #fw_two kbt.settings
execute store result score #fw_sz kbt.settings run data get entity @s Pos[2]
execute positioned ~ ~0.5 ~ align xyz positioned ~0.5 ~ ~0.5 run function kbt:fake_warp/walk_1x1
