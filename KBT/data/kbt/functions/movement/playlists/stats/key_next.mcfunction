execute store result score #rc_target kbt.settings run data get storage kbt:playlist_stats key_queue[0]
scoreboard players set #rc_catalog_op kbt.settings 0
function kbt:routes/creator/catalog/scan_begin
data modify storage kbt:playlist_stats definition set value {id:0,definition:{}}
data modify storage kbt:playlist_stats definition.id set from storage kbt:playlist_stats key_queue[0]
data modify storage kbt:route_identity input set value {}
execute if data storage kbt:route_runtime found run data modify storage kbt:route_identity input set from storage kbt:route_runtime found
function kbt:routes/identity/build
data modify storage kbt:playlist_stats definition.definition set from storage kbt:route_identity value
data modify storage kbt:playlist_stats key.definitions append from storage kbt:playlist_stats definition
data remove storage kbt:playlist_stats key_queue[0]
execute if data storage kbt:playlist_stats key_queue[0] run function kbt:movement/playlists/stats/key_next
