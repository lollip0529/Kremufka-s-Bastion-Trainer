data modify storage kbt:ranked_loot stack set from storage kbt:ranked_loot items[0]

scoreboard players set stack_count kbt.settings 0
execute if data storage kbt:ranked_loot stack{id:"minecraft:obsidian"} store result score stack_count kbt.settings run data get storage kbt:ranked_loot stack.Count
scoreboard players operation chest_obsidian kbt.settings += stack_count kbt.settings

scoreboard players set stack_count kbt.settings 0
execute if data storage kbt:ranked_loot stack{id:"minecraft:iron_ingot"} store result score stack_count kbt.settings run data get storage kbt:ranked_loot stack.Count 9
execute if data storage kbt:ranked_loot stack{id:"minecraft:iron_nugget"} store result score stack_count kbt.settings run data get storage kbt:ranked_loot stack.Count
scoreboard players operation chest_iron kbt.settings += stack_count kbt.settings

data remove storage kbt:ranked_loot items[0]
execute if data storage kbt:ranked_loot items[0] run function kbt:practice/ranked_loot/count
