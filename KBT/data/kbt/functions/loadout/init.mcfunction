scoreboard objectives add kbt.loadout trigger
scoreboard objectives add kbt.edit dummy
execute in minecraft:the_nether run forceload add 1004 -1007
execute unless score #loadout kbt.settings matches 0..3 run scoreboard players set #loadout kbt.settings 0
execute unless score #reverse_pickaxe kbt.settings matches 0..1 run scoreboard players set #reverse_pickaxe kbt.settings 0
execute unless score #savestate_tool kbt.settings matches 0..1 run scoreboard players set #savestate_tool kbt.settings 0
scoreboard players enable @a kbt.loadout
