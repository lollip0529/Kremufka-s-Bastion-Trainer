scoreboard players set #settings_open_hit kbt.settings 1
execute align xyz positioned ~0.5 ~ ~0.5 as @e[type=minecraft:armor_stand,tag=kbt.settings_chest,distance=..0.1] at @s run function kbt:settings/open/reset
execute align xyz positioned ~0.5 ~ ~0.5 as @e[type=minecraft:armor_stand,tag=kbt.rp_settings_chest,distance=..0.1] at @s run function kbt:settings/open/reset
execute if score #settings_open_ray kbt.settings matches 1 if score #rp_active kbt.settings matches 1 if entity @s[tag=kbt.rp_runner] align xyz positioned ~0.5 ~0.5 ~0.5 run function kbt:routes/practice/loot/open
