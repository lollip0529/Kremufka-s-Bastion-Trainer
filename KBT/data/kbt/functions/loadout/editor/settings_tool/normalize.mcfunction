scoreboard players set #el_settings_movement kbt.settings 0
execute if data storage kbt:routes draft{mode:"movement"} run scoreboard players set #el_settings_movement kbt.settings 1
execute if score @s kbt.el_edit matches 1 run scoreboard players set #el_settings_movement kbt.settings 0
execute if score @s kbt.el_edit matches 1 positioned 1000 129 -1000 if entity @s[distance=..32] run scoreboard players set #el_settings_movement kbt.settings 1
data modify storage kbt:loadouts runtime.items[{tag:{kbtRouteWand:1b,kbtRouteTool:9}}].tag.CustomModelData set value 9
execute if score #el_settings_movement kbt.settings matches 0 run function kbt:loadout/editor/settings_tool/route
execute if score #el_settings_movement kbt.settings matches 1 run function kbt:loadout/editor/settings_tool/movement
