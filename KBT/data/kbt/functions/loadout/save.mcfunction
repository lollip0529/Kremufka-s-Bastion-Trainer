execute if score @s kbt.el_edit matches 1 run function kbt:loadout/editor/prompt
execute unless score @s kbt.el_edit matches 1 unless score @s kbt.edit matches 1..3 run tellraw @s {"text":"Choose Edit on a loadout slot first","color":"red"}
execute unless score @s kbt.el_edit matches 1 if score @s kbt.edit matches 1 run function kbt:loadout/save/1
execute unless score @s kbt.el_edit matches 1 if score @s kbt.edit matches 2 run function kbt:loadout/save/2
execute unless score @s kbt.el_edit matches 1 if score @s kbt.edit matches 3 run function kbt:loadout/save/3
