data modify storage kbt:fake_warp patch set value {Motion:[0d,0d,0d]}
data modify storage kbt:fake_warp patch.Pos set from storage kbt:fake_warp replay[0].pos
data modify entity @s {} merge from storage kbt:fake_warp patch
tag @s remove kbt.fw_replay
scoreboard players set #fw_replay_found kbt.settings 1
