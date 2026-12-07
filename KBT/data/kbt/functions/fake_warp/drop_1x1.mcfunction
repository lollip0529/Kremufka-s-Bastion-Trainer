execute if block ~ ~-2 ~ #kbt:fake_warp/support positioned ~ ~-1 ~ run function kbt:fake_warp/drop_land1
execute if score #fw_candidate kbt.settings matches 0 if block ~ ~-2 ~ #kbt:fake_warp/passable if block ~ ~-3 ~ #kbt:fake_warp/support positioned ~ ~-2 ~ run function kbt:fake_warp/drop_land2
execute if score #fw_candidate kbt.settings matches 0 if block ~ ~-2 ~ #kbt:fake_warp/passable if block ~ ~-3 ~ #kbt:fake_warp/passable if block ~ ~-4 ~ #kbt:fake_warp/support positioned ~ ~-3 ~ run function kbt:fake_warp/drop_land3
