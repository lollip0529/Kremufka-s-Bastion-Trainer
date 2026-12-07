scoreboard players add #fw_fails kbt.settings 1
scoreboard players remove #fw_remaining kbt.settings 2
scoreboard players set #fw_state kbt.settings 1
execute if score #fw_remaining kbt.settings matches ..0 as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_current,limit=1] run function kbt:fake_warp/mob_done
