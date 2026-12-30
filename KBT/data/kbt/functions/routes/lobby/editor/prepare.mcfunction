execute if block -996 129 999 minecraft:air run setblock -996 129 999 minecraft:chest[facing=west]{CustomName:'{"text":"Route Editor"}'}
execute if block -996 129 1003 minecraft:air run setblock -996 129 1003 minecraft:lectern[facing=west,has_book=true]
execute if block -996 129 1003 minecraft:lectern[has_book=false] run setblock -996 129 1003 minecraft:lectern[facing=west,has_book=true]
data modify storage kbt:lobby_editor foreign set value []
data modify storage kbt:lobby_editor foreign set from block -996 129 999 Items
data remove storage kbt:lobby_editor foreign[{tag:{kbt_route_menu:1b}}]
execute if data storage kbt:lobby_editor foreign[0] run title @a[distance=..8] actionbar {"text":"Take your items back to use the editor chest","color":"yellow"}
execute unless data storage kbt:lobby_editor foreign[0] if block -996 129 999 minecraft:chest if block -996 129 1003 minecraft:lectern run function kbt:routes/lobby/editor/build
