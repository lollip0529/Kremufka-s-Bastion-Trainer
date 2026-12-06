data remove block ~ ~ ~ Items
data modify block ~ ~ ~ LootTable set from storage kbt:route_loot entry.table
data remove block ~ ~ ~ LootTableSeed
execute if score #ranked_loot kbt.settings matches 1 run summon minecraft:area_effect_cloud ~ ~-1 ~ {Duration:200,Tags:["kbt.ranked_chest"]}
