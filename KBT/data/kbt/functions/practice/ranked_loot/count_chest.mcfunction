scoreboard players set chest_obsidian kbt.settings 0
scoreboard players set chest_iron kbt.settings 0

data remove storage kbt:ranked_loot items
data modify storage kbt:ranked_loot items set from block ~ ~ ~ Items
execute if data storage kbt:ranked_loot items[0] run function kbt:practice/ranked_loot/count
