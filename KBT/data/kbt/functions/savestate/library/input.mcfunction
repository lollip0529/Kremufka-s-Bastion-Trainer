function kbt:savestate/library/context
execute if score #ss_menu_ok kbt.settings matches 1 if score #ss_lib_ready kbt.settings matches 1 run function kbt:savestate/library/dispatch
execute unless score #ss_menu_ok kbt.settings matches 1 run tellraw @s {"text":"Use Save Start in the practice lobby.","color":"yellow"}
scoreboard players set @s kbt.ss_menu 0
scoreboard players enable @s kbt.ss_menu
