scoreboard players set #ss_already_selected kbt.settings 0
execute if score @s kbt.ss_select = #ss_slot kbt.settings run scoreboard players set #ss_already_selected kbt.settings 1
execute if score #ss_already_selected kbt.settings matches 0 run scoreboard players operation @s kbt.ss_select = #ss_slot kbt.settings
execute if score #ss_already_selected kbt.settings matches 1 run scoreboard players reset @s kbt.ss_select
