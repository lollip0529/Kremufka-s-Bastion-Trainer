data modify storage kbt:route_favorites input set from storage kbt:route_browser selected
function kbt:route_browser/catalog/favorites/key
scoreboard players set #rb_edit_tag kbt.settings 1
data modify storage kbt:route_chest kept set value []
function kbt:route_browser/catalog/chest/find_tag
scoreboard players set #rb_edit_tag kbt.settings 0
scoreboard players add #rb_tag kbt.settings 1
data modify storage kbt:route_chest entry.key set from storage kbt:route_favorites key
execute store result storage kbt:route_chest entry.tag int 1 run scoreboard players get #rb_tag kbt.settings
execute if score #rb_tag kbt.settings matches 1..3 run data modify storage kbt:route_chest kept append from storage kbt:route_chest entry
data modify storage kbt:route_chest tags set from storage kbt:route_chest kept
scoreboard players set #rb_book_redraw kbt.settings 1
