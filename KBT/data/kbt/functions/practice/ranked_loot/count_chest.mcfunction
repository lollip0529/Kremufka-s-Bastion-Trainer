scoreboard players set chest_obsidian kbt.settings 0
scoreboard players set chest_iron kbt.settings 0
data remove storage kbt:ranked_loot items
data modify storage kbt:ranked_loot items set from block ~ ~ ~ Items
data modify storage kbt:ranked_loot stack set value []
data modify storage kbt:ranked_loot stack append from storage kbt:ranked_loot items[{id:"minecraft:obsidian"}].Count
execute if data storage kbt:ranked_loot stack[0] run function kbt:practice/ranked_loot/count_obsidian
data modify storage kbt:ranked_loot stack append from storage kbt:ranked_loot items[{id:"minecraft:iron_ingot"}].Count
execute if data storage kbt:ranked_loot stack[0] run function kbt:practice/ranked_loot/count_ingot
data modify storage kbt:ranked_loot stack append from storage kbt:ranked_loot items[{id:"minecraft:iron_nugget"}].Count
execute if data storage kbt:ranked_loot stack[0] run function kbt:practice/ranked_loot/count
