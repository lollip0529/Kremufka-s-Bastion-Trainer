scoreboard players set #ss_menu_ok kbt.settings 0
execute if entity @s[predicate=kbt:in_nether,gamemode=adventure,scores={kbt.hp=1..}] positioned 21 129 29 if entity @s[distance=..16] run scoreboard players set #ss_menu_ok kbt.settings 1
execute if entity @s[predicate=kbt:in_nether,gamemode=adventure,scores={kbt.hp=1..}] positioned -1000 129 1001 if entity @s[distance=..16] run scoreboard players set #ss_menu_ok kbt.settings 1
execute if score @s kbt.creator matches 1 run scoreboard players set #ss_menu_ok kbt.settings 0
execute if score @s kbt.edit matches 1..3 run scoreboard players set #ss_menu_ok kbt.settings 0
