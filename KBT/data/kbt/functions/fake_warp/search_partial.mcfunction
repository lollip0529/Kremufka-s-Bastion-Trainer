execute as @e[type=minecraft:armor_stand,tag=kbt.fw_node,distance=..16] if score @s kbt.fw_id = #fw_closest_id kbt.settings at @s in minecraft:the_nether run function kbt:fake_warp/finish_walk
