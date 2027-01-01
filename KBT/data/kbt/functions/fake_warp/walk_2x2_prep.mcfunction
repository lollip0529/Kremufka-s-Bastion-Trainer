data modify storage kbt:fake_warp pos set from entity @s Pos
execute store result score #fw_sx kbt.settings run data get storage kbt:fake_warp pos[0] 2
scoreboard players add #fw_sx kbt.settings 1
scoreboard players operation #fw_sx kbt.settings /= #fw_two kbt.settings
execute store result score #fw_sy kbt.settings run data get storage kbt:fake_warp pos[1] 2
scoreboard players add #fw_sy kbt.settings 1
scoreboard players operation #fw_sy kbt.settings /= #fw_two kbt.settings
execute store result score #fw_sz kbt.settings run data get storage kbt:fake_warp pos[2] 2
scoreboard players add #fw_sz kbt.settings 1
scoreboard players operation #fw_sz kbt.settings /= #fw_two kbt.settings
execute positioned ~0.5 ~0.5 ~0.5 align xyz run function kbt:fake_warp/walk_2x2
