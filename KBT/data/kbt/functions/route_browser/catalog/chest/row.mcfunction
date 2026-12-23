data modify storage kbt:route_chest choices append from storage kbt:route_chest queue[0]
data modify storage kbt:route_favorites input set from storage kbt:route_chest queue[0]
function kbt:route_browser/catalog/favorites/check
function kbt:route_browser/catalog/chest/find_tag
execute store result score #rb_id kbt.settings run data get storage kbt:route_chest queue[0].id
data modify block -1004 255 1003 Text1 set value '{"nbt":"queue[0].name","storage":"kbt:route_chest","color":"white","italic":false}'
data modify storage kbt:route_chest route set value {Slot:0b,id:"minecraft:polished_blackstone_bricks",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Route","color":"gold","italic":false}',Lore:['{"text":"Click to select this route.","color":"gray","italic":false}']}}}
execute if score #rb_id kbt.settings = #rb_selected_id kbt.settings run data modify storage kbt:route_chest route.tag.Enchantments set value [{}]
execute if score #rb_id kbt.settings = #rb_selected_id kbt.settings run data modify storage kbt:route_chest route.tag.display.Lore[0] set value '{"text":"Selected - use Start in the lobby.","color":"aqua","italic":false}'
execute if data storage kbt:route_favorites input{difficulty:1} run data modify storage kbt:route_chest route.id set value "minecraft:emerald"
execute if data storage kbt:route_favorites input{difficulty:1} run data modify storage kbt:route_chest route.tag.display.Lore prepend value '{"text":"Beginner","color":"green","italic":false}'
execute if data storage kbt:route_favorites input{difficulty:2} run data modify storage kbt:route_chest route.id set value "minecraft:gold_ingot"
execute if data storage kbt:route_favorites input{difficulty:2} run data modify storage kbt:route_chest route.tag.display.Lore prepend value '{"text":"Intermediate","color":"yellow","italic":false}'
execute if data storage kbt:route_favorites input{difficulty:3} run data modify storage kbt:route_chest route.id set value "minecraft:redstone"
execute if data storage kbt:route_favorites input{difficulty:3} run data modify storage kbt:route_chest route.tag.display.Lore prepend value '{"text":"Advanced","color":"red","italic":false}'
execute if score #rb_tag kbt.settings matches 1 run data modify storage kbt:route_chest route.id set value "minecraft:clock"
execute if score #rb_tag kbt.settings matches 1 run data modify storage kbt:route_chest route.tag.display.Lore prepend value '{"text":"Practice","color":"aqua","italic":false}'
execute if score #rb_tag kbt.settings matches 2 run data modify storage kbt:route_chest route.id set value "minecraft:firework_star"
execute if score #rb_tag kbt.settings matches 2 run data modify storage kbt:route_chest route.tag.display.Lore prepend value '{"text":"Review","color":"gold","italic":false}'
execute if score #rb_tag kbt.settings matches 3 run data modify storage kbt:route_chest route.id set value "minecraft:lime_dye"
execute if score #rb_tag kbt.settings matches 3 run data modify storage kbt:route_chest route.tag.display.Lore prepend value '{"text":"Learned","color":"green","italic":false}'
data modify storage kbt:route_chest route.tag.display.Name set from block -1004 255 1003 Text1
execute store result storage kbt:route_chest route.Slot byte 1 run scoreboard players get #rb_column kbt.settings
data modify storage kbt:route_chest items append from storage kbt:route_chest route
data modify storage kbt:route_chest star set value {Slot:9b,id:"minecraft:glowstone_dust",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Add Favorite","color":"gold","italic":false}'}}}
execute if score #rb_fav_found kbt.settings matches 1 run data modify storage kbt:route_chest star set value {Slot:9b,id:"minecraft:gold_block",Count:1b,tag:{kbt_menu:1b,kbt_route_menu:1b,display:{Name:'{"text":"Remove Favorite","color":"gold","italic":false}'}}}
data modify storage kbt:route_chest star.tag.display.Lore set value []
data modify storage kbt:route_chest star.tag.display.Lore append from block -1004 255 1003 Text1
scoreboard players operation #rb_star_slot kbt.settings = #rb_column kbt.settings
execute store result storage kbt:route_chest star.Slot byte 1 run scoreboard players add #rb_star_slot kbt.settings 9
scoreboard players add #rb_column kbt.settings 1
data modify storage kbt:route_chest items append from storage kbt:route_chest star
data remove storage kbt:route_chest queue[0]
execute if score #rb_column kbt.settings matches ..8 if data storage kbt:route_chest queue[0] run function kbt:route_browser/catalog/chest/row
