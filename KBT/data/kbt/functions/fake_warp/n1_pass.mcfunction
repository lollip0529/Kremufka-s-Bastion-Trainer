execute if block ~ ~-1 ~ #kbt:fake_warp/support run function kbt:fake_warp/candidate
execute if score #fw_candidate kbt.settings matches 0 if block ~ ~-1 ~ #kbt:fake_warp/passable run function kbt:fake_warp/drop_1x1
