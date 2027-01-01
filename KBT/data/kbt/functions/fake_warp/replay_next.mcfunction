execute store result score #fw_replay_x kbt.settings run data get storage kbt:fake_warp replay[0].origin[0] 1000
execute store result score #fw_replay_y kbt.settings run data get storage kbt:fake_warp replay[0].origin[1] 1000
execute store result score #fw_replay_z kbt.settings run data get storage kbt:fake_warp replay[0].origin[2] 1000
scoreboard players operation #fw_lo_x kbt.settings = #fw_replay_x kbt.settings
scoreboard players operation #fw_lo_y kbt.settings = #fw_replay_y kbt.settings
scoreboard players operation #fw_lo_z kbt.settings = #fw_replay_z kbt.settings
scoreboard players remove #fw_lo_x kbt.settings 200
scoreboard players remove #fw_lo_y kbt.settings 200
scoreboard players remove #fw_lo_z kbt.settings 200
scoreboard players add #fw_replay_x kbt.settings 200
scoreboard players add #fw_replay_y kbt.settings 200
scoreboard players add #fw_replay_z kbt.settings 200
scoreboard players set #fw_replay_hog kbt.settings 0
execute store result score #fw_replay_hog kbt.settings run data get storage kbt:fake_warp replay[0].hog
scoreboard players set #fw_replay_found kbt.settings 0
execute if score #fw_replay_hog kbt.settings matches 1 as @e[type=minecraft:hoglin,tag=kbt.fw_replay] run function kbt:fake_warp/replay_match
execute if score #fw_replay_hog kbt.settings matches 0 as @e[type=minecraft:piglin,tag=kbt.fw_replay] run function kbt:fake_warp/replay_match
data remove storage kbt:fake_warp replay[0]
execute if data storage kbt:fake_warp replay[0] run function kbt:fake_warp/replay_next
