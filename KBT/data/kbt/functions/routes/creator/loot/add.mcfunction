data modify storage kbt:loot_editor target set from storage kbt:route_runtime element.block_pos
scoreboard players set #loot_duplicate kbt.settings 0
data modify storage kbt:loot_editor stages set from storage kbt:routes draft.stages
execute if data storage kbt:loot_editor stages[0] run function kbt:routes/creator/loot/scan_stage
execute unless score #loot_duplicate kbt.settings matches 1 run function kbt:routes/creator/points/commit
execute if score #loot_duplicate kbt.settings matches 1 run tellraw @s {"text":"This chest block is already marked in this stage.","color":"yellow"}
data remove storage kbt:loot_editor target
