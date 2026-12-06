execute store result score #mpl_check_playlist_id kbt.settings run data get storage kbt:movement_playlists display_id
function kbt:movement/playlists/lookup
scoreboard players set #mv_pb_ticks kbt.settings -1
execute if data storage kbt:movement_playlists runtime.selected.id run function kbt:movement/playlists/stats/read_selected
execute unless data storage kbt:movement_playlists runtime.selected.id run data remove storage kbt:movement_playlists display_id
