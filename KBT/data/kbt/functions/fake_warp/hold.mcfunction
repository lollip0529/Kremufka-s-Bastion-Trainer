data modify storage kbt:fake_warp patch set value {Pos:[0d,0d,0d],Motion:[0d,0d,0d]}
execute store result storage kbt:fake_warp patch.Pos[0] double 0.000001 run scoreboard players get @s kbt.fw_x
execute store result storage kbt:fake_warp patch.Pos[1] double 0.000001 run scoreboard players get @s kbt.fw_y
execute store result storage kbt:fake_warp patch.Pos[2] double 0.000001 run scoreboard players get @s kbt.fw_z
function kbt:fake_warp/release
