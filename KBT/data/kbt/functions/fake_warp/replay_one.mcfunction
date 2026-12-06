data modify entity @s Pos set from storage kbt:fake_warp replay[0].pos
data modify entity @s Motion set value [0d,0d,0d]
tag @s add kbt.fw_replayed
scoreboard players set #fw_replay_found kbt.settings 1
