data modify block ~ ~ ~ Items set value []

scoreboard players add current bastion.rng 1
execute if entity @s[tag=kbt.rl_other] run data merge block ~ ~ ~ {LootTable:"minecraft:chests/bastion_other"}
execute if entity @s[tag=kbt.rl_bridge] run data merge block ~ ~ ~ {LootTable:"minecraft:chests/bastion_bridge"}
execute store result block ~ ~ ~ LootTableSeed long 1 run scoreboard players get current bastion.rng
function kbt:practice/ranked_loot/unpack
