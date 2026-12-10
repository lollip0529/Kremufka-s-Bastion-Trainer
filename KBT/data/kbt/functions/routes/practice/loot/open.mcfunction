function kbt:routes/practice/loot/match
execute if block ~ ~ ~ #kbt:routes/loot_chests if block ~ ~ ~ minecraft:chest[type=left,facing=north] positioned ~1 ~ ~ run function kbt:routes/practice/loot/match
execute if block ~ ~ ~ minecraft:chest[type=right,facing=north] positioned ~-1 ~ ~ run function kbt:routes/practice/loot/match
execute if block ~ ~ ~ minecraft:chest[type=left,facing=south] positioned ~-1 ~ ~ run function kbt:routes/practice/loot/match
execute if block ~ ~ ~ minecraft:chest[type=right,facing=south] positioned ~1 ~ ~ run function kbt:routes/practice/loot/match
execute if block ~ ~ ~ minecraft:chest[type=left,facing=east] positioned ~ ~ ~1 run function kbt:routes/practice/loot/match
execute if block ~ ~ ~ minecraft:chest[type=right,facing=east] positioned ~ ~ ~-1 run function kbt:routes/practice/loot/match
execute if block ~ ~ ~ minecraft:chest[type=left,facing=west] positioned ~ ~ ~-1 run function kbt:routes/practice/loot/match
execute if block ~ ~ ~ minecraft:chest[type=right,facing=west] positioned ~ ~ ~1 run function kbt:routes/practice/loot/match
