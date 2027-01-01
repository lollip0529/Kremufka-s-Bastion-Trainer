data modify storage kbt:fake_warp pos set from entity @s Pos
execute store result score #fw_sx kbt.settings run data get storage kbt:fake_warp pos[0] 1
execute store result score #fw_sy kbt.settings run data get storage kbt:fake_warp pos[1] 2
scoreboard players add #fw_sy kbt.settings 1
scoreboard players operation #fw_sy kbt.settings /= #fw_two kbt.settings
execute store result score #fw_sz kbt.settings run data get storage kbt:fake_warp pos[2] 1
execute positioned ~ ~0.5 ~ align xyz positioned ~0.5 ~ ~0.5 run function kbt:fake_warp/walk_1x1
