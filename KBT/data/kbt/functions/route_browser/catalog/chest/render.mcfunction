scoreboard players set #rb_redraw kbt.settings 0
scoreboard players set #rb_size kbt.settings 9
scoreboard players operation #rb_pages kbt.settings = #rb_count kbt.settings
scoreboard players add #rb_pages kbt.settings 8
scoreboard players operation #rb_pages kbt.settings /= #rb_size kbt.settings
execute unless score #rb_pages kbt.settings matches 1.. run scoreboard players set #rb_pages kbt.settings 1
execute unless score #rb_page kbt.settings matches 1.. run scoreboard players set #rb_page kbt.settings 1
execute if score #rb_page kbt.settings > #rb_pages kbt.settings run scoreboard players operation #rb_page kbt.settings = #rb_pages kbt.settings
scoreboard players operation #rb_skip kbt.settings = #rb_page kbt.settings
scoreboard players remove #rb_skip kbt.settings 1
scoreboard players operation #rb_skip kbt.settings *= #rb_size kbt.settings
data modify storage kbt:route_chest queue set from storage kbt:route_browser all_matches
execute if score #rb_skip kbt.settings matches 1.. if data storage kbt:route_chest queue[0] run function kbt:route_browser/catalog/chest/skip
data modify storage kbt:route_chest items set value []
data modify storage kbt:route_chest choices set value []
scoreboard players set #rb_column kbt.settings 0
execute if score #rb_seen_type kbt.settings matches 0 run data modify storage kbt:route_chest type set value "Bridge"
execute if score #rb_seen_type kbt.settings matches 1 run data modify storage kbt:route_chest type set value "Treasure"
execute if score #rb_seen_type kbt.settings matches 2 run data modify storage kbt:route_chest type set value "Housing"
execute if score #rb_seen_type kbt.settings matches 3 run data modify storage kbt:route_chest type set value "Stables"
data modify storage kbt:route_chest filter set value "All difficulties"
execute if score #rb_seen_diff kbt.settings matches 1 run data modify storage kbt:route_chest filter set value "Beginner"
execute if score #rb_seen_diff kbt.settings matches 2 run data modify storage kbt:route_chest filter set value "Intermediate"
execute if score #rb_seen_diff kbt.settings matches 3 run data modify storage kbt:route_chest filter set value "Advanced"
setblock -1004 254 1003 minecraft:barrier
setblock -1004 255 1003 minecraft:oak_sign{Text1:'[{"text":"Page ","color":"aqua","italic":false},{"score":{"name":"#rb_page","objective":"kbt.settings"}},{"text":" / "},{"score":{"name":"#rb_pages","objective":"kbt.settings"}}]',Text3:'[{"nbt":"type","storage":"kbt:route_chest","color":"gold","italic":false},{"text":" / "},{"nbt":"filter","storage":"kbt:route_chest"}]',Text2:'{"nbt":"selected.name","storage":"kbt:route_browser","color":"aqua","italic":false}'}
execute if score #rb_page kbt.settings matches 2.. run data modify storage kbt:route_chest items append value {Slot:18b,id:"minecraft:arrow",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Previous Page","color":"gold","italic":false}'}}}
data modify storage kbt:route_chest items append value {Slot:19b,id:"minecraft:gilded_blackstone",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Built-in Routes","color":"gold","italic":false}'}}}
data modify storage kbt:route_chest items append value {Slot:20b,id:"minecraft:chest",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Custom Routes","color":"gold","italic":false}'}}}
execute if score #rb_source kbt.settings matches 0 run data modify storage kbt:route_chest items[{Slot:19b}].tag.Enchantments set value [{}]
execute if score #rb_source kbt.settings matches 1 run data modify storage kbt:route_chest items[{Slot:20b}].tag.Enchantments set value [{}]
execute if score #rb_fav_filter kbt.settings matches 0 run data modify storage kbt:route_chest items append value {Slot:21b,id:"minecraft:gold_ingot",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Show Favorites","color":"gold","italic":false}'}}}
execute if score #rb_fav_filter kbt.settings matches 1 run data modify storage kbt:route_chest items append value {Slot:21b,id:"minecraft:gold_block",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Show All Routes","color":"gold","italic":false}'}}}
data modify storage kbt:route_chest items append value {Slot:22b,id:"minecraft:paper",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Routes","color":"gold","italic":false}',Lore:['{"text":"Select a route, then use Start in the lobby.","color":"gray","italic":false}']}}}
data modify storage kbt:route_chest items[{Slot:22b}].tag.display.Lore prepend from block -1004 255 1003 Text3
data modify storage kbt:route_chest items[{Slot:22b}].tag.display.Name set from block -1004 255 1003 Text1
execute if data storage kbt:route_browser selected run data modify storage kbt:route_chest items append value {Slot:23b,id:"minecraft:name_tag",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Change Selected Tag","color":"gold","italic":false}',Lore:['{"text":"Practice > Review > Learned > None","color":"gray","italic":false}']}}}
execute if data storage kbt:route_browser selected run data modify storage kbt:route_chest items append value {Slot:24b,id:"minecraft:writable_book",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Route Info","color":"gold","italic":false}',Lore:['{"text":"Send author notes to chat.","color":"gray","italic":false}']}}}
execute if data storage kbt:route_browser selected run data modify storage kbt:route_chest items[{Slot:23b}].tag.display.Lore prepend from block -1004 255 1003 Text2
execute if data storage kbt:route_browser selected run data modify storage kbt:route_chest items[{Slot:24b}].tag.display.Lore prepend from block -1004 255 1003 Text2
data modify storage kbt:route_chest items append value {Slot:25b,id:"minecraft:compass",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"More Routes","color":"gold","italic":false}',Lore:['{"text":"Show the Discord link in chat.","color":"gray","italic":false}']}}}
execute if score #rb_page kbt.settings < #rb_pages kbt.settings run data modify storage kbt:route_chest items append value {Slot:26b,id:"minecraft:arrow",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Next Page","color":"gold","italic":false}'}}}
execute unless data storage kbt:route_chest queue[0] run data modify storage kbt:route_chest items append value {Slot:4b,id:"minecraft:barrier",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"No matching routes","color":"red","italic":false}',Lore:['{"text":"Try another source or filter.","color":"gray","italic":false}']}}}
execute if data storage kbt:route_chest queue[0] run function kbt:route_browser/catalog/chest/row
data remove storage kbt:route_chest queue
setblock -1004 255 1003 minecraft:air
setblock -1004 254 1003 minecraft:air
data modify block ~ ~ ~ Items set from storage kbt:route_chest items
data modify storage kbt:route_chest observed set from block ~ ~ ~ Items
