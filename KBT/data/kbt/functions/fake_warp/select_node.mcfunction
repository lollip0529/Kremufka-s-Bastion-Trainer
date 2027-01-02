scoreboard players set #fw_best kbt.settings 2147483647
scoreboard players operation #fw_best kbt.settings < @e[type=minecraft:armor_stand,tag=kbt.fw_open,distance=..16] kbt.fw_f
scoreboard players set #fw_popped kbt.settings 0
execute unless score #arena_pad kbt.settings matches 1..2 as @e[type=minecraft:armor_stand,tag=kbt.fw_open,distance=..16] if score @s kbt.fw_f = #fw_best kbt.settings if score #fw_popped kbt.settings matches 0 at @s in minecraft:the_nether run function kbt:fake_warp/expand
execute if score #arena_pad kbt.settings matches 1 as @e[type=minecraft:armor_stand,tag=kbt.fw_open,distance=..16] if score @s kbt.fw_f = #fw_best kbt.settings if score #fw_popped kbt.settings matches 0 at @s in minecraft:the_nether positioned ~1024 ~ ~ run function kbt:fake_warp/expand
execute if score #arena_pad kbt.settings matches 2 as @e[type=minecraft:armor_stand,tag=kbt.fw_open,distance=..16] if score @s kbt.fw_f = #fw_best kbt.settings if score #fw_popped kbt.settings matches 0 at @s in minecraft:the_nether positioned ~512 ~ ~ run function kbt:fake_warp/expand
execute if score #fw_popped kbt.settings matches 0 run function kbt:fake_warp/search_end
