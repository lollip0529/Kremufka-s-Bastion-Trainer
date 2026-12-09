data modify storage kbt:loot_editor entry set from storage kbt:loot_editor elements[0]
scoreboard players set #loot_compare kbt.settings -1
execute if data storage kbt:loot_editor entry{type:23} run data modify storage kbt:loot_editor compare set from storage kbt:loot_editor elements[0].block_pos
execute if data storage kbt:loot_editor entry{type:23} store success score #loot_compare kbt.settings run data modify storage kbt:loot_editor compare set from storage kbt:loot_editor target
execute if score #loot_compare kbt.settings matches 0 run scoreboard players set #loot_duplicate kbt.settings 1
data remove storage kbt:loot_editor elements[0]
execute unless score #loot_duplicate kbt.settings matches 1 if data storage kbt:loot_editor elements[0] run function kbt:routes/creator/loot/scan_element
