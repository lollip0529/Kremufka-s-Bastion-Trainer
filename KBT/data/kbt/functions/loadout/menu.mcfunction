execute if score @s kbt.el_edit matches 1 run function kbt:loadout/editor/prompt
execute unless score @s kbt.el_edit matches 1 run function kbt:loadout/menu_ready
