data modify storage kbt:ranked_loot previous set from block ~ ~ ~ Items
function kbt:practice/ranked_loot/count_chest
scoreboard players operation total_obsidian kbt.settings -= chest_obsidian kbt.settings
scoreboard players operation total_iron kbt.settings -= chest_iron kbt.settings

scoreboard players set reroll_tries kbt.settings 0
function kbt:practice/ranked_loot/roll_obsidian
execute if score new_obsidian kbt.settings matches ..4 run data modify block ~ ~ ~ Items set from storage kbt:ranked_loot previous
execute if score new_obsidian kbt.settings matches ..4 run function kbt:practice/ranked_loot/count_chest

scoreboard players operation total_obsidian kbt.settings += chest_obsidian kbt.settings
scoreboard players operation total_iron kbt.settings += chest_iron kbt.settings
tag @s add kbt.rl_locked
