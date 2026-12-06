scoreboard players set min_chest_y kbt.settings 168
execute as @e[type=minecraft:area_effect_cloud,tag=kbt.ranked_chest] at @s positioned ~ ~1 ~ run function kbt:practice/ranked_loot/mark_chest
scoreboard players set total_obsidian kbt.settings 0
scoreboard players set total_iron kbt.settings 0
execute as @e[type=minecraft:area_effect_cloud,tag=kbt.ranked_chest,tag=!kbt.rl_stable,tag=!kbt.rl_locked] at @s positioned ~ ~1 ~ run function kbt:practice/ranked_loot/fill_chest
execute if score total_obsidian kbt.settings matches ..4 run function kbt:practice/ranked_loot/ensure_obsidian
execute if score total_iron kbt.settings matches ..26 run function kbt:practice/ranked_loot/ensure_iron
data remove storage kbt:ranked_loot items
data remove storage kbt:ranked_loot stack
data remove storage kbt:ranked_loot previous
