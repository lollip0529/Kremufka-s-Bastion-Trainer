scoreboard players set #led_dirty kbt.settings 1
data modify storage kbt:lobby_editor foreign set from storage kbt:lobby_editor observed
data remove storage kbt:lobby_editor foreign[{tag:{kbt_route_menu:1b}}]
execute unless data storage kbt:lobby_editor foreign[0] run function kbt:routes/lobby/editor/chest/click
clear @a[distance=..8] #kbt:menu_tokens{kbt_route_menu:1b}
kill @e[type=minecraft:item,distance=..8,nbt={Item:{tag:{kbt_route_menu:1b}}}]
execute if score #led_act kbt.settings matches 1.. run function kbt:routes/lobby/editor/act
