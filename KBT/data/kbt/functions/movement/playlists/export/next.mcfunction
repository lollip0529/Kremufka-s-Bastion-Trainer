execute store result score #rc_target kbt.settings run data get storage kbt:playlist_export queue[0]
scoreboard players set #rc_catalog_op kbt.settings 0
function kbt:routes/creator/catalog/scan_begin
scoreboard players set #mpl_export_record kbt.settings 0
execute if data storage kbt:route_runtime found{mode:"movement",ready:1b,source:0} run scoreboard players set #mpl_export_record kbt.settings 1
execute if data storage kbt:route_runtime found{mode:"movement",ready:1b,source:1} if data storage kbt:route_runtime found.recipe.seed unless data storage kbt:route_runtime found.import_key run scoreboard players set #mpl_export_record kbt.settings 1
execute unless score #mpl_export_record kbt.settings matches 1 run scoreboard players set #mpl_export_valid kbt.settings 0
execute if score #mpl_export_record kbt.settings matches 1 run data modify storage kbt:playlist_export record set from storage kbt:route_runtime found
execute if score #mpl_export_record kbt.settings matches 1 run data remove storage kbt:playlist_export record.layout
execute if score #mpl_export_record kbt.settings matches 1 run data remove storage kbt:playlist_export record.generation
execute if score #mpl_export_record kbt.settings matches 1 run data remove storage kbt:playlist_export record.visuals
execute if score #mpl_export_record kbt.settings matches 1 run data modify storage kbt:playlist_export payload.records append from storage kbt:playlist_export record
data remove storage kbt:playlist_export queue[0]
execute if score #mpl_export_valid kbt.settings matches 1 if data storage kbt:playlist_export queue[0] run function kbt:movement/playlists/export/next
