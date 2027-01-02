# Copy a translated double position without moving the original or rounding through a score.
execute if score #rp_save_pad kbt.settings matches 1 run tp @e[type=minecraft:area_effect_cloud,tag=kbt.rp_position,limit=1] ~-1024 ~ ~
execute if score #rp_save_pad kbt.settings matches 2 run tp @e[type=minecraft:area_effect_cloud,tag=kbt.rp_position,limit=1] ~-512 ~ ~
execute if entity @s[type=minecraft:item] run function kbt:routes/practice/items/capture_one
execute if entity @s[type=minecraft:item] run data modify storage kbt:route_items captured[-1].Pos set from entity @e[type=minecraft:area_effect_cloud,tag=kbt.rp_position,limit=1] Pos
execute unless entity @s[type=minecraft:item] run function kbt:routes/practice/mobs/capture_one
execute unless entity @s[type=minecraft:item] run data modify storage kbt:route_mobs captured[-1].data.Pos set from entity @e[type=minecraft:area_effect_cloud,tag=kbt.rp_position,limit=1] Pos
