scoreboard players set #fw_wait kbt.settings 0
execute if score #fw_walk_ticks kbt.settings matches 1.. run function kbt:fake_warp/post_wait_loop
scoreboard players operation #fw_wait kbt.settings -= #fw_walk_ticks kbt.settings
scoreboard players operation #fw_remaining kbt.settings -= #fw_wait kbt.settings
execute if score #fw_remaining kbt.settings matches ..0 as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_current,limit=1] run function kbt:fake_warp/mob_done
execute if score #fw_state kbt.settings matches 2 run scoreboard players set #fw_state kbt.settings 1
