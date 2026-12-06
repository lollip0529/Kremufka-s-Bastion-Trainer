execute store result score #mpl_check_playlist_id kbt.settings run data get storage kbt:movement_playlists ui.pick.id
function kbt:movement/playlists/lookup
data modify storage kbt:playlist_export payload set value {v:1,kind:"movement_playlist",playlist:{},records:[]}
data modify storage kbt:playlist_export payload.playlist set from storage kbt:movement_playlists runtime.selected
data remove storage kbt:playlist_export queue
execute if data storage kbt:movement_playlists runtime.selected.trial_ids run data modify storage kbt:playlist_export queue set from storage kbt:movement_playlists runtime.selected.trial_ids
scoreboard players set #mpl_export_valid kbt.settings 1
execute unless data storage kbt:playlist_export queue[0] run scoreboard players set #mpl_export_valid kbt.settings 0
execute if data storage kbt:playlist_export queue[256] run scoreboard players set #mpl_export_valid kbt.settings 0
execute if score #mpl_export_valid kbt.settings matches 1 run function kbt:movement/playlists/export/next
execute if score #mpl_export_valid kbt.settings matches 1 run function kbt:movement/playlists/export/open
execute unless score #mpl_export_valid kbt.settings matches 1 run tellraw @s {"text":"Playlist export requires 1-256 trials with portable generation recipes Built-in trials are supported; imported block layouts need a separate layout export","color":"yellow"}
data remove storage kbt:playlist_export queue
data remove storage kbt:playlist_export record
data remove storage kbt:playlist_export payload
