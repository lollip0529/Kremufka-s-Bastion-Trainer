scoreboard players set #rb_book_redraw kbt.settings 0
data modify storage kbt:route_book view set value {type:"Bridge",source:"Built-in"}
execute if score #rb_seen_type kbt.settings matches 1 run data modify storage kbt:route_book view.type set value "Treasure"
execute if score #rb_seen_type kbt.settings matches 2 run data modify storage kbt:route_book view.type set value "Housing"
execute if score #rb_seen_type kbt.settings matches 3 run data modify storage kbt:route_book view.type set value "Stables"
execute if score #rb_source kbt.settings matches 1 run data modify storage kbt:route_book view.source set value "Custom"
data modify storage kbt:route_book view.source_button set value '{"text":"[Custom]","color":"dark_aqua","clickEvent":{"action":"run_command","value":"/trigger kbt.rb_book set 4"},"hoverEvent":{"action":"show_text","contents":"Show custom routes"}}'
execute if score #rb_source kbt.settings matches 1 run data modify storage kbt:route_book view.source_button set value '{"text":"[Built-in]","color":"dark_aqua","clickEvent":{"action":"run_command","value":"/trigger kbt.rb_book set 4"},"hoverEvent":{"action":"show_text","contents":"Show built-in routes"}}'
data modify storage kbt:route_book view.filter_button set value '{"text":"[Favorites]","color":"dark_aqua","clickEvent":{"action":"run_command","value":"/trigger kbt.rb_book set 5"},"hoverEvent":{"action":"show_text","contents":"Show favorites only"}}'
execute if score #rb_fav_filter kbt.settings matches 1 run data modify storage kbt:route_book view.filter_button set value '{"text":"[Show All]","color":"dark_aqua","clickEvent":{"action":"run_command","value":"/trigger kbt.rb_book set 5"},"hoverEvent":{"action":"show_text","contents":"Show all routes"}}'
data modify storage kbt:route_book view.pb set value '["",{"text":"PB: ","color":"dark_gray"},"--"]'
execute if score #rb_pb_found kbt.settings matches 1 run data modify storage kbt:route_book view.pb set value '["",{"text":"PB: ","color":"dark_gray"},{"nbt":"view.pad_min","storage":"kbt:route_browser"},{"score":{"name":"#rb_minutes","objective":"kbt.settings"}},":",{"nbt":"view.pad_sec","storage":"kbt:route_browser"},{"score":{"name":"#rb_seconds","objective":"kbt.settings"}},".",{"nbt":"view.pad_ms","storage":"kbt:route_browser"},{"score":{"name":"#rb_millis","objective":"kbt.settings"}}]'
data modify storage kbt:route_book choices set value []
data modify storage kbt:route_book queue set from storage kbt:route_browser all_matches
scoreboard players set #rb_book_budget kbt.settings 100
execute if data storage kbt:route_book queue[0] run function kbt:route_browser/catalog/book/mark
data modify storage kbt:route_book pages set value ['["",{"text":"No route selected","bold":true},"\\n\\n",{"text":"[Browse Routes]","color":"dark_aqua","clickEvent":{"action":"change_page","value":"2"},"hoverEvent":{"action":"show_text","contents":"Turn to the route list"}}]']
execute if data storage kbt:route_browser selected run function kbt:route_browser/catalog/book/selected
function kbt:route_browser/catalog/book/list
data modify storage kbt:route_book notes set value []
execute if data storage kbt:route_browser selected.info[0] run data modify storage kbt:route_book notes set from storage kbt:route_browser selected.info
setblock -1004 254 1003 minecraft:barrier
setblock -1004 255 1003 minecraft:oak_sign
execute if data storage kbt:route_book notes[0] run function kbt:route_browser/catalog/book/note
setblock -1004 255 1003 minecraft:air
setblock -1004 254 1003 minecraft:air
data modify storage kbt:route_book book set value {id:"minecraft:written_book",Count:1b,tag:{title:"Practice Routes",author:"Kremufka",kbt_menu:1b,kbt_route_menu:1b}}
data modify storage kbt:route_book book.tag.pages set from storage kbt:route_book pages
data modify block ~ ~ ~ Book set from storage kbt:route_book book
execute if score #rb_book_page kbt.settings matches 0.. store result block ~ ~ ~ Page int 1 run scoreboard players get #rb_book_page kbt.settings
scoreboard players set #rb_book_page kbt.settings -1
clear @a[distance=..8] minecraft:written_book{kbt_route_menu:1b}
