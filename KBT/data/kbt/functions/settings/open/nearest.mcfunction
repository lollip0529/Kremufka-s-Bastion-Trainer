tag @e[type=minecraft:armor_stand,tag=kbt.open_candidate] remove kbt.open_candidate
tag @e[type=minecraft:armor_stand,tag=kbt.settings_chest,distance=..6] add kbt.open_candidate
tag @e[type=minecraft:armor_stand,tag=kbt.rp_settings_chest,distance=..6] add kbt.open_candidate
execute at @e[type=minecraft:armor_stand,tag=kbt.open_candidate,sort=nearest,limit=1] if block ~ ~ ~ minecraft:chest[type=single] run function kbt:settings/open/target
tag @e[type=minecraft:armor_stand,tag=kbt.open_candidate] remove kbt.open_candidate
