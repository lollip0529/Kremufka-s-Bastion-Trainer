execute store result score #mpl_import_seen kbt.settings run data get storage kbt:playlist_import seen_queue[0].id
execute if score #mpl_import_seen kbt.settings = #mpl_import_id kbt.settings run scoreboard players set #mpl_import_valid kbt.settings 0
data remove storage kbt:playlist_import seen_queue[0]
execute if data storage kbt:playlist_import seen_queue[0] run function kbt:movement/playlists/import/check_duplicate
