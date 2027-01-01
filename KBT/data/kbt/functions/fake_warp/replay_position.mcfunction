# Replay runs synchronously. Each unclaimed mob stays at its original position.
data modify storage kbt:fake_warp pos set from entity @s Pos
execute store result score @s kbt.fw_x run data get storage kbt:fake_warp pos[0] 1000
execute store result score @s kbt.fw_y run data get storage kbt:fake_warp pos[1] 1000
execute store result score @s kbt.fw_z run data get storage kbt:fake_warp pos[2] 1000
tag @s add kbt.fw_replay
