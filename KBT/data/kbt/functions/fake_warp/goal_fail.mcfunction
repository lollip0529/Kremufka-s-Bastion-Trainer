scoreboard players add #fw_fails kbt.settings 1
scoreboard players remove #fw_remaining kbt.settings 5
execute if score #fw_remaining kbt.settings matches ..0 run function kbt:fake_warp/mob_done
