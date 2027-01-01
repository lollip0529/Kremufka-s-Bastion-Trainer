execute store result score stack_count kbt.settings run data get storage kbt:ranked_loot stack[-1] 9
scoreboard players operation chest_iron kbt.settings += stack_count kbt.settings
data remove storage kbt:ranked_loot stack[-1]
execute if data storage kbt:ranked_loot stack[0] run function kbt:practice/ranked_loot/count_ingot
