scoreboard players remove #fw_budget kbt.settings 30
execute if score #fw_state kbt.settings matches 0 run function kbt:fake_warp/next
execute if score #fw_state kbt.settings matches 1 if score #fw_budget kbt.settings matches 1.. as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_current,limit=1] at @s run function kbt:fake_warp/walk
execute unless score #arena_pad kbt.settings matches 1..2 if score #fw_state kbt.settings matches 2 if score #fw_budget kbt.settings matches 1.. as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_current,limit=1] at @s in minecraft:the_end run function kbt:fake_warp/search
execute if score #arena_pad kbt.settings matches 1 if score #fw_state kbt.settings matches 2 if score #fw_budget kbt.settings matches 1.. as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_current,limit=1] at @s in minecraft:the_end positioned ~-1024 ~ ~ run function kbt:fake_warp/search
execute if score #arena_pad kbt.settings matches 2 if score #fw_state kbt.settings matches 2 if score #fw_budget kbt.settings matches 1.. as @e[type=#kbt:fake_warp/mobs,tag=kbt.fw_current,limit=1] at @s in minecraft:the_end positioned ~-512 ~ ~ run function kbt:fake_warp/search
execute if score #fw_active kbt.settings matches 1 if score #fw_budget kbt.settings matches 1.. run function kbt:fake_warp/work_loop
