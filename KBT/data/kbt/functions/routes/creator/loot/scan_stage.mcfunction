execute store result score #loot_stage kbt.settings run data get storage kbt:loot_editor stages[0].index
execute if score #loot_stage kbt.settings = #rc_stage kbt.settings run data modify storage kbt:loot_editor elements set from storage kbt:loot_editor stages[0].elements
execute if score #loot_stage kbt.settings = #rc_stage kbt.settings if data storage kbt:loot_editor elements[0] run function kbt:routes/creator/loot/scan_element
data remove storage kbt:loot_editor stages[0]
execute unless score #loot_duplicate kbt.settings matches 1 if data storage kbt:loot_editor stages[0] run function kbt:routes/creator/loot/scan_stage
