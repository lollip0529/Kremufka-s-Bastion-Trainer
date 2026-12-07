scoreboard players set #fw_remaining kbt.settings 0
execute as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_current,limit=1] run function kbt:fake_warp/mob_done
