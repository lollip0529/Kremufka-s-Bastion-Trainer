scoreboard players set #sat_expected kbt.settings 1
execute if score #saturation kbt.settings matches 1..20 run scoreboard players operation #sat_expected kbt.settings = #saturation kbt.settings
scoreboard players set #sat_remaining kbt.settings 0
execute store result score #sat_remaining kbt.settings run data get block ~ ~ ~ Items[{tag:{kbt_menu:1b,kbt_action:"saturation"}}].Count
execute unless score #sat_remaining kbt.settings = #sat_expected kbt.settings run function kbt:settings/saturation/menu/open
