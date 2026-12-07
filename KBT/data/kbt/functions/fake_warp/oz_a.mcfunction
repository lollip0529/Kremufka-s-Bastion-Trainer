execute if score #fw_oz kbt.settings matches -3..3 run function kbt:fake_warp/oz_b
execute if score #fw_oz kbt.settings matches 4..10 positioned ~ ~ ~7 run function kbt:fake_warp/oz_p7
execute if score #fw_oz kbt.settings matches -10..-4 positioned ~ ~ ~-7 run function kbt:fake_warp/oz_m7
