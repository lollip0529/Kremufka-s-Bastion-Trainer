scoreboard players add reroll_tries kbt.settings 1
function kbt:practice/ranked_loot/reroll_chest
function kbt:practice/ranked_loot/count_chest

scoreboard players operation new_iron kbt.settings = total_iron kbt.settings
scoreboard players operation new_iron kbt.settings += chest_iron kbt.settings
scoreboard players operation new_obsidian kbt.settings = total_obsidian kbt.settings
scoreboard players operation new_obsidian kbt.settings += chest_obsidian kbt.settings
execute if score new_iron kbt.settings matches ..26 if score reroll_tries kbt.settings matches ..63 run function kbt:practice/ranked_loot/roll_iron
execute if score new_obsidian kbt.settings matches ..4 if score reroll_tries kbt.settings matches ..63 run function kbt:practice/ranked_loot/roll_iron
