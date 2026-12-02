scoreboard players set #ss_start_handled kbt.settings 0
execute if entity @s[type=minecraft:player] if score @s kbt.ss_select matches 1.. at @s run function kbt:savestate/library/start_general_player
execute unless entity @s[type=minecraft:player] as @p if score @s kbt.ss_select matches 1.. at @s run function kbt:savestate/library/start_general_player
execute unless score #ss_start_handled kbt.settings matches 1 run function kbt:start_ready
