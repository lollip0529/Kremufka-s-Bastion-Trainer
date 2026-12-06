scoreboard players set #fw_best kbt.settings 2147483647
scoreboard players set #fw_best_h kbt.settings 2147483647
scoreboard players operation #fw_best kbt.settings < @e[tag=kbt.fw_open] kbt.fw_f
execute as @e[tag=kbt.fw_open] if score @s kbt.fw_f = #fw_best kbt.settings run scoreboard players operation #fw_best_h kbt.settings < @s kbt.fw_h
tag @e[tag=kbt.fw_selected] remove kbt.fw_selected
execute as @e[tag=kbt.fw_open] if score @s kbt.fw_f = #fw_best kbt.settings if score @s kbt.fw_h = #fw_best_h kbt.settings run tag @s add kbt.fw_selected
execute as @e[tag=kbt.fw_selected,limit=1] at @s run function kbt:fake_warp/expand
