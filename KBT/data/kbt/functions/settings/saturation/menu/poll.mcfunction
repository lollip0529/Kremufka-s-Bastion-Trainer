execute unless score @s kbt.saturation = #saturation kbt.settings run function kbt:settings/refresh
scoreboard players set #sat_direction kbt.settings -1
execute unless data block ~ ~ ~ Items[{Slot:12b,tag:{kbt_menu:1b,kbt_action:"saturation_minus"}}] run function kbt:settings/cycle_saturation
scoreboard players set #sat_direction kbt.settings 1
execute unless data block ~ ~ ~ Items[{Slot:14b,tag:{kbt_menu:1b,kbt_action:"saturation_plus"}}] run function kbt:settings/cycle_saturation
scoreboard players set #sat_expected kbt.settings 1
execute if score #saturation kbt.settings matches 1..20 run scoreboard players operation #sat_expected kbt.settings = #saturation kbt.settings
scoreboard players set #sat_remaining kbt.settings 0
execute store result score #sat_remaining kbt.settings run data get block ~ ~ ~ Items[{Slot:13b,tag:{kbt_menu:1b,kbt_action:"saturation"}}].Count
execute unless score #sat_remaining kbt.settings = #sat_expected kbt.settings run function kbt:settings/refresh
execute unless data block ~ ~ ~ Items[{Slot:4b,tag:{kbt_menu:1b,kbt_action:"saturation_title"}}] run function kbt:settings/refresh
execute unless data block ~ ~ ~ Items[{Slot:22b,tag:{kbt_menu:1b,kbt_action:"saturation_back"}}] run function kbt:settings/saturation/menu/close
