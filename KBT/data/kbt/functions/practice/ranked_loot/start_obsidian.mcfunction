data modify storage kbt:ranked_loot previous set from block ~ ~ ~ Items
function kbt:practice/ranked_loot/count_chest
scoreboard players operation total_obsidian kbt.settings -= chest_obsidian kbt.settings
scoreboard players operation total_iron kbt.settings -= chest_iron kbt.settings

scoreboard players set reroll_tries kbt.settings 0
execute if entity @s[tag=bastion_chest] run function kbt:practice/ranked_loot/record_roll
function kbt:practice/ranked_loot/roll_obsidian
execute if entity @s[tag=bastion_chest] store result storage kbt:share arena.rerolls[-1].tries int 1 run scoreboard players get reroll_tries kbt.settings
execute if score new_obsidian kbt.settings matches ..4 run data modify block ~ ~ ~ Items set from storage kbt:ranked_loot previous
execute if score new_obsidian kbt.settings matches ..4 run function kbt:practice/ranked_loot/count_chest

scoreboard players operation total_obsidian kbt.settings += chest_obsidian kbt.settings
scoreboard players operation total_iron kbt.settings += chest_iron kbt.settings
tag @s add kbt.rl_locked
