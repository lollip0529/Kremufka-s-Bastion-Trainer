data modify block -1004 255 1003 Text1 set value '{"nbt":"queue[0].name","storage":"kbt:lobby_editor","color":"white","italic":false}'
data modify block -1004 255 1003 Text2 set value '[{"nbt":"queue[0].type","storage":"kbt:lobby_editor","color":"gray","italic":false},{"text":" / "},{"nbt":"queue[0].difficulty","storage":"kbt:lobby_editor"}]'
data modify block -1004 255 1003 Text3 set value '{"nbt":"queue[0].state","storage":"kbt:lobby_editor","color":"gray","italic":false}'
data modify storage kbt:lobby_editor route set value {Slot:0b,id:"minecraft:stone",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Route","color":"gold","italic":false}',Lore:['{"text":"Click to select this route.","color":"gray","italic":false}']}}}
data modify storage kbt:lobby_editor route.id set from storage kbt:lobby_editor queue[0].icon
execute if data storage kbt:lobby_editor queue[0].selected run data modify storage kbt:lobby_editor route.tag.Enchantments set value [{}]
execute if data storage kbt:lobby_editor queue[0].selected run data modify storage kbt:lobby_editor route.tag.display.Lore[0] set value '{"text":"Selected - use the buttons below.","color":"aqua","italic":false}'
data modify storage kbt:lobby_editor route.tag.display.Lore prepend from block -1004 255 1003 Text3
data modify storage kbt:lobby_editor route.tag.display.Lore prepend from block -1004 255 1003 Text2
data modify storage kbt:lobby_editor route.tag.display.Name set from block -1004 255 1003 Text1
execute store result storage kbt:lobby_editor route.Slot byte 1 run scoreboard players get #led_column kbt.settings
data modify storage kbt:lobby_editor items append from storage kbt:lobby_editor route
data remove storage kbt:lobby_editor queue[0]
scoreboard players add #led_column kbt.settings 1
execute if score #led_column kbt.settings matches ..17 if data storage kbt:lobby_editor queue[0] run function kbt:routes/lobby/editor/chest/row
