scoreboard players enable @s kbt.el_menu
execute unless score @s kbt.el_prompt matches 1.. run tellraw @s [{"text":"Editor Tools: arrange your editor tools, inventory, armor and offhand. ","color":"aqua"},{"text":"[Save] ","color":"green","clickEvent":{"action":"run_command","value":"/trigger kbt.el_menu set 1"}},{"text":"[Cancel]","color":"red","clickEvent":{"action":"run_command","value":"/trigger kbt.el_menu set 2"}}]
scoreboard players set @s kbt.el_prompt 6
