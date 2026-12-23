execute store success score #rb_changed kbt.settings run data modify storage kbt:route_chest observed set from block ~ ~ ~ Items
execute if score #rb_redraw kbt.settings matches 1 run scoreboard players set #rb_changed kbt.settings 1
execute if score #rb_changed kbt.settings matches 1 run function kbt:route_browser/catalog/chest/update
