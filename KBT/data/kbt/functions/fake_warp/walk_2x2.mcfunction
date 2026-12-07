function kbt:fake_warp/check_stand_2x2
execute if score #fw_stand_ok kbt.settings matches 1 run function kbt:fake_warp/decide
execute if score #fw_stand_ok kbt.settings matches 0 run function kbt:fake_warp/mob_done
