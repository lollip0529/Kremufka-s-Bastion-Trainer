execute if score #fw_oy kbt.settings matches -2..2 run function kbt:fake_warp/oy_b
execute if score #fw_oy kbt.settings matches 3..7 positioned ~ ~5 ~ run function kbt:fake_warp/oy_p5
execute if score #fw_oy kbt.settings matches -7..-3 positioned ~ ~-5 ~ run function kbt:fake_warp/oy_m5
