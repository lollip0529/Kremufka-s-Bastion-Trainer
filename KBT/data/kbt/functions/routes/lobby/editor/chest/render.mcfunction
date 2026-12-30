scoreboard players set #led_size kbt.settings 18
execute store result score #led_pages kbt.settings run data get storage kbt:lobby_editor choices
scoreboard players add #led_pages kbt.settings 17
scoreboard players operation #led_pages kbt.settings /= #led_size kbt.settings
execute unless score #led_pages kbt.settings matches 1.. run scoreboard players set #led_pages kbt.settings 1
execute unless score #led_page kbt.settings matches 1.. run scoreboard players set #led_page kbt.settings 1
execute if score #led_page kbt.settings > #led_pages kbt.settings run scoreboard players operation #led_page kbt.settings = #led_pages kbt.settings
scoreboard players operation #led_skip kbt.settings = #led_page kbt.settings
scoreboard players remove #led_skip kbt.settings 1
scoreboard players operation #led_skip kbt.settings *= #led_size kbt.settings
data modify storage kbt:lobby_editor queue set from storage kbt:lobby_editor choices
execute if score #led_skip kbt.settings matches 1.. if data storage kbt:lobby_editor queue[0] run function kbt:routes/lobby/editor/skip
data modify storage kbt:lobby_editor items set value []
scoreboard players set #led_column kbt.settings 0
setblock -1004 254 1003 minecraft:barrier
setblock -1004 255 1003 minecraft:oak_sign
execute unless data storage kbt:lobby_editor queue[0] run data modify storage kbt:lobby_editor items append value {Slot:4b,id:"minecraft:barrier",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"No routes here","color":"red","italic":false}',Lore:['{"text":"Try another tab, or make a new route.","color":"gray","italic":false}']}}}
execute if data storage kbt:lobby_editor queue[0] run function kbt:routes/lobby/editor/chest/row
data modify block -1004 255 1003 Text1 set value '{"nbt":"view.name","storage":"kbt:lobby_editor","color":"aqua","italic":false}'
data modify block -1004 255 1003 Text2 set value '[{"text":"Page ","color":"gray","italic":false},{"score":{"name":"#led_page","objective":"kbt.settings"}},{"text":" / "},{"score":{"name":"#led_pages","objective":"kbt.settings"}}]'
execute if score #led_page kbt.settings matches 2.. run data modify storage kbt:lobby_editor items append value {Slot:18b,id:"minecraft:arrow",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Previous Page","color":"gold","italic":false}',Lore:['{"text":"","color":"gray","italic":false}']}}}
data modify storage kbt:lobby_editor items append value {Slot:19b,id:"minecraft:chest",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Custom Routes","color":"gold","italic":false}',Lore:['{"text":"Routes you made.","color":"gray","italic":false}']}}}
data modify storage kbt:lobby_editor items append value {Slot:20b,id:"minecraft:compass",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Imported Routes","color":"gold","italic":false}',Lore:['{"text":"Routes you imported.","color":"gray","italic":false}']}}}
data modify storage kbt:lobby_editor items append value {Slot:21b,id:"minecraft:paper",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Drafts","color":"gold","italic":false}',Lore:['{"text":"Unsaved work: current and backup.","color":"gray","italic":false}']}}}
execute if score #led_tab kbt.settings matches 0 run data modify storage kbt:lobby_editor items[{Slot:19b}].tag.Enchantments set value [{}]
execute if score #led_tab kbt.settings matches 1 run data modify storage kbt:lobby_editor items[{Slot:20b}].tag.Enchantments set value [{}]
execute if score #led_tab kbt.settings matches 2 run data modify storage kbt:lobby_editor items[{Slot:21b}].tag.Enchantments set value [{}]
data modify storage kbt:lobby_editor items append value {Slot:22b,id:"minecraft:lime_dye",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"New Route","color":"green","italic":false}',Lore:['{"text":"Pick a bastion in chat.","color":"gray","italic":false}']}}}
execute if data storage kbt:lobby_editor selected run data modify storage kbt:lobby_editor items append value {Slot:23b,id:"minecraft:writable_book",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Edit Route","color":"gold","italic":false}',Lore:['{"text":"Open it in the editor.","color":"gray","italic":false}']}}}
execute if data storage kbt:lobby_editor selected.import_key run data modify storage kbt:lobby_editor items[{Slot:23b}].tag.display set value {Name:'{"text":"Edit Copy","color":"gold","italic":false}',Lore:['{"text":"Make an editable custom copy.","color":"gray","italic":false}']}
execute if data storage kbt:lobby_editor selected unless data storage kbt:lobby_editor selected.import_key run data modify storage kbt:lobby_editor items append value {Slot:24b,id:"minecraft:chest_minecart",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Export Route","color":"gold","italic":false}',Lore:['{"text":"Save it as an .nbt file.","color":"gray","italic":false}']}}}
execute if data storage kbt:lobby_editor selected unless data storage kbt:lobby_editor selected.import_key run data modify storage kbt:lobby_editor items append value {Slot:25b,id:"minecraft:red_dye",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Delete Route","color":"red","italic":false}',Lore:['{"text":"Confirm in chat.","color":"gray","italic":false}']}}}
execute if score #led_page kbt.settings < #led_pages kbt.settings run data modify storage kbt:lobby_editor items append value {Slot:26b,id:"minecraft:arrow",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Next Page","color":"gold","italic":false}',Lore:['{"text":"","color":"gray","italic":false}']}}}
execute if data storage kbt:lobby_editor items[{Slot:18b}] run data modify storage kbt:lobby_editor items[{Slot:18b}].tag.display.Lore prepend from block -1004 255 1003 Text2
execute if data storage kbt:lobby_editor items[{Slot:26b}] run data modify storage kbt:lobby_editor items[{Slot:26b}].tag.display.Lore prepend from block -1004 255 1003 Text2
execute if data storage kbt:lobby_editor items[{Slot:23b}] run data modify storage kbt:lobby_editor items[{Slot:23b}].tag.display.Lore prepend from block -1004 255 1003 Text1
execute if data storage kbt:lobby_editor items[{Slot:24b}] run data modify storage kbt:lobby_editor items[{Slot:24b}].tag.display.Lore prepend from block -1004 255 1003 Text1
execute if data storage kbt:lobby_editor items[{Slot:25b}] run data modify storage kbt:lobby_editor items[{Slot:25b}].tag.display.Lore prepend from block -1004 255 1003 Text1
setblock -1004 255 1003 minecraft:air
setblock -1004 254 1003 minecraft:air
data modify block -996 129 999 Items set from storage kbt:lobby_editor items
data modify storage kbt:lobby_editor observed set from block -996 129 999 Items
