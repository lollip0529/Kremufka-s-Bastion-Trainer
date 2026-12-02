data modify storage kbt:routes draft set from storage kbt:route_runtime write_record
data modify storage kbt:routes editor.history set value []
data modify storage kbt:routes editor.redo set value []
data remove storage kbt:route_move session
data remove storage kbt:route_edit selection
function kbt:routes/creator/visuals/rebuild
data modify storage kbt:route_practice route set from storage kbt:route_runtime write_record
data modify storage kbt:route_practice element set from storage kbt:route_practice route.start
function kbt:routes/practice/marker/spawn
data modify entity @e[type=minecraft:armor_stand,tag=kbt.rp_start_point,limit=1] Rotation set from storage kbt:route_practice route.start.rotation
tp @s @e[type=minecraft:armor_stand,tag=kbt.rp_start_point,limit=1]
kill @e[type=minecraft:armor_stand,tag=kbt.rp_start_point]
tellraw @s {"text":"Chunk borders fixed. Updated points and bastion layout saved.","color":"green"}
execute unless data storage kbt:routes draft.recipe run tellraw @s {"text":"This route has no generation data. NBT export requires an existing generation recipe.","color":"yellow"}
