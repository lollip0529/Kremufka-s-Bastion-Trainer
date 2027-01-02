data modify storage kbt:route_builtin promotion_favorite set from storage kbt:route_builtin promotion_favorites_queue[0]
scoreboard players set #rc_target kbt.settings -1
execute if data storage kbt:route_builtin promotion_favorite.id store result score #rc_target kbt.settings run data get storage kbt:route_builtin promotion_favorite.id
scoreboard players set #rc_catalog_op kbt.settings 0
function kbt:routes/creator/catalog/scan_begin
execute if data storage kbt:route_builtin promotion_favorite{source:1} unless data storage kbt:route_builtin promotion_favorite.import_key if data storage kbt:route_runtime found{source:0,promoted:1b} run data modify storage kbt:route_builtin promotion_favorite.source set value 0
data modify storage kbt:route_builtin promotion_favorites_result append from storage kbt:route_builtin promotion_favorite
data remove storage kbt:route_builtin promotion_favorites_queue[0]
execute if data storage kbt:route_builtin promotion_favorites_queue[0] run function kbt:routes/builtin/promote_batch_favorites
