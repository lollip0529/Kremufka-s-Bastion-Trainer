execute store result score #mpl_check_playlist_id kbt.settings run data get storage kbt:movement_playlists ui.pick.id
function kbt:movement/playlists/lookup
execute if data storage kbt:movement_playlists runtime.selected.id run function kbt:movement/playlists/ui/edit_ready
