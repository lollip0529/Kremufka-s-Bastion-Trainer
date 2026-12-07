execute if score #fw_closest_id kbt.settings matches 1.. run function kbt:fake_warp/search_partial
execute if score #fw_closest_id kbt.settings matches 0 run function kbt:fake_warp/search_fail
