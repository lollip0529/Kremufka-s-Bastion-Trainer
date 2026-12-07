execute if score #fw_active kbt.settings matches 1 if score #fw_clock kbt.settings matches ..2400 run schedule function kbt:fake_warp/tick_2 1t replace
execute if score #fw_active kbt.settings matches 1 if score #fw_clock kbt.settings matches ..2400 run function kbt:fake_warp/batch
