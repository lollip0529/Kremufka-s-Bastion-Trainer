execute store result score #fw_replay_dx kbt.settings run data get entity @s Pos[0] 1000
execute store result score #fw_replay_dy kbt.settings run data get entity @s Pos[1] 1000
execute store result score #fw_replay_dz kbt.settings run data get entity @s Pos[2] 1000
scoreboard players operation #fw_replay_dx kbt.settings -= #fw_replay_x kbt.settings
scoreboard players operation #fw_replay_dy kbt.settings -= #fw_replay_y kbt.settings
scoreboard players operation #fw_replay_dz kbt.settings -= #fw_replay_z kbt.settings
execute if score #fw_replay_dx kbt.settings matches -200..200 if score #fw_replay_dy kbt.settings matches -200..200 if score #fw_replay_dz kbt.settings matches -200..200 run function kbt:fake_warp/replay_one
