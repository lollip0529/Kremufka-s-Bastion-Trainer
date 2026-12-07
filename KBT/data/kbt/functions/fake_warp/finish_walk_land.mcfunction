execute if score @s kbt.fw_id matches 1.. run function kbt:fake_warp/finish_walk_move
execute if score @s kbt.fw_id matches 0 run function kbt:fake_warp/finish_walk_end
