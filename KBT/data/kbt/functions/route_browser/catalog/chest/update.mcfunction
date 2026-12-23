data modify storage kbt:route_chest foreign set from storage kbt:route_chest observed
data remove storage kbt:route_chest foreign[{tag:{kbt_route_menu:1b}}]
execute if data storage kbt:route_chest foreign[0] run title @s actionbar {"text":"Take your items back to use the route chest","color":"yellow"}
execute if data storage kbt:route_chest foreign[0] run scoreboard players set #rb_redraw kbt.settings 2
execute unless data storage kbt:route_chest foreign[0] if score #rb_redraw kbt.settings matches 0 run function kbt:route_browser/catalog/chest/click
execute unless data storage kbt:route_chest foreign[0] run function kbt:route_browser/catalog/chest/render
clear @a[distance=..8] #kbt:menu_tokens{kbt_route_menu:1b}
kill @e[type=minecraft:item,distance=..8,nbt={Item:{tag:{kbt_route_menu:1b}}}]
