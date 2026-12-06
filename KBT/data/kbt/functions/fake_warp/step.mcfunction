scoreboard players operation #fw_dispatch kbt.settings = #fw_state kbt.settings
execute if score #fw_dispatch kbt.settings matches 0 run function kbt:fake_warp/next
execute if score #fw_dispatch kbt.settings matches 1 as @e[type=minecraft:piglin,tag=kbt.fw_current,limit=1] at @s run function kbt:fake_warp/walk
execute if score #fw_dispatch kbt.settings matches 2 run function kbt:fake_warp/search
execute if score #fw_dispatch kbt.settings matches 3 run function kbt:fake_warp/move
