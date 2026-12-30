execute store success score #led_changed kbt.settings run data modify storage kbt:lobby_editor observed set from block -996 129 999 Items
execute if score #led_changed kbt.settings matches 1 at @s run function kbt:routes/lobby/editor/chest/update
