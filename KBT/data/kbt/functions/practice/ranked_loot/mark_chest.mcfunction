execute if entity @s[tag=bastion_chest] store result score @s kbt.settings run data get block ~ ~ ~ LootTableSeed
execute if data block ~ ~ ~ {LootTable:"minecraft:chests/bastion_other"} run tag @s add kbt.rl_other
execute if data block ~ ~ ~ {LootTable:"minecraft:chests/bastion_bridge"} run tag @s add kbt.rl_bridge
execute if data block ~ ~ ~ {LootTable:"minecraft:chests/bastion_treasure"} run tag @s add kbt.rl_treasure
execute if data block ~ ~ ~ {LootTable:"minecraft:chests/bastion_hoglin_stable"} run tag @s add kbt.rl_stable
execute unless entity @s[tag=kbt.rl_other] unless entity @s[tag=kbt.rl_bridge] unless entity @s[tag=kbt.rl_treasure] unless entity @s[tag=kbt.rl_stable] run tag @s add kbt.rl_locked

execute unless data block ~ ~ ~ LootTable run tag @s add kbt.rl_locked

execute if score #rank_type kbt.settings matches 1 store result score chest_y kbt.settings run data get entity @s Pos[1]
execute if score #rank_type kbt.settings matches 1 if score chest_y kbt.settings < min_chest_y kbt.settings run tag @s add kbt.rl_locked
