execute if score @s kbt.fw_f < #fw_best kbt.settings run function kbt:fake_warp/best
execute if score @s kbt.fw_f = #fw_best kbt.settings if score @s kbt.fw_h < #fw_best_h kbt.settings run function kbt:fake_warp/best
