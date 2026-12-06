data modify storage kbt:fake_warp move_pos set from storage kbt:fake_warp path[0].pos
scoreboard players remove #fw_remaining kbt.settings 8
data remove storage kbt:fake_warp path[0]
execute if data storage kbt:fake_warp path[0] if score #fw_remaining kbt.settings matches 8.. run function kbt:fake_warp/move_one
