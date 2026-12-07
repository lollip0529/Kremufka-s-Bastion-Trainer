scoreboard players operation #fw_remaining kbt.settings -= #fw_walk_ticks kbt.settings
execute if score #fw_remaining kbt.settings matches ..0 as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_current,limit=1] run function kbt:fake_warp/mob_done
execute if score #fw_state kbt.settings matches 2 if score #fw_remaining kbt.settings matches 1.. run function kbt:fake_warp/post_wait
