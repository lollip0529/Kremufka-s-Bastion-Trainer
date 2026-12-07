execute if score @s kbt.fw_cum_t <= #fw_max_t kbt.settings run function kbt:fake_warp/finish_walk_land
execute if score @s kbt.fw_cum_t > #fw_max_t kbt.settings run function kbt:fake_warp/backtrack_start
