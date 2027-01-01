scoreboard players set #ss_hotbar kbt.settings -1
execute unless data entity @s SelectedItem store result score #ss_hotbar kbt.settings run data get entity @s SelectedItemSlot
execute if score #ss_hotbar kbt.settings matches 0 run loot replace entity @s hotbar.0 1 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
execute if score #ss_hotbar kbt.settings matches 1 run loot replace entity @s hotbar.1 1 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
execute if score #ss_hotbar kbt.settings matches 2 run loot replace entity @s hotbar.2 1 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
execute if score #ss_hotbar kbt.settings matches 3 run loot replace entity @s hotbar.3 1 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
execute if score #ss_hotbar kbt.settings matches 4 run loot replace entity @s hotbar.4 1 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
execute if score #ss_hotbar kbt.settings matches 5 run loot replace entity @s hotbar.5 1 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
execute if score #ss_hotbar kbt.settings matches 6 run loot replace entity @s hotbar.6 1 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
execute if score #ss_hotbar kbt.settings matches 7 run loot replace entity @s hotbar.7 1 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
execute if score #ss_hotbar kbt.settings matches 8 run loot replace entity @s hotbar.8 1 mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
execute unless score #ss_hotbar kbt.settings matches 0..8 run loot give @s mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
