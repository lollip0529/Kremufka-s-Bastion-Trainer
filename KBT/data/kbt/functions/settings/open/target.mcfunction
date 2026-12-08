scoreboard players set #settings_open_hit kbt.settings 1
execute align xyz positioned ~0.5 ~ ~0.5 as @e[type=minecraft:armor_stand,tag=kbt.settings_chest,distance=..0.1] at @s run function kbt:settings/open/reset
execute align xyz positioned ~0.5 ~ ~0.5 as @e[type=minecraft:armor_stand,tag=kbt.rp_settings_chest,distance=..0.1] at @s run function kbt:settings/open/reset
