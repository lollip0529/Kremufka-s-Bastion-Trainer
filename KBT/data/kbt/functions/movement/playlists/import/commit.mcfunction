data modify storage kbt:playlist_import result set value {id:0,name:"",trial_ids:[]}
execute store result storage kbt:playlist_import result.id int 1 run scoreboard players get #mpl_save_id kbt.settings
data modify storage kbt:playlist_import result.name set from storage kbt:playlist_import payload.playlist.name
data modify storage kbt:playlist_import result.trial_ids set from storage kbt:playlist_import mapped_ids
execute if data storage kbt:playlist_import payload.playlist.rank_thresholds run data modify storage kbt:playlist_import result.rank_thresholds set from storage kbt:playlist_import payload.playlist.rank_thresholds
execute unless data storage kbt:movement_playlists records run data modify storage kbt:movement_playlists records set value []
data modify storage kbt:movement_playlists records append from storage kbt:playlist_import result
scoreboard players add #mpl_save_id kbt.settings 1
execute store result storage kbt:movement_playlists meta.next_id int 1 run scoreboard players get #mpl_save_id kbt.settings
scoreboard players set #mpl_import_revision kbt.settings 0
execute if data storage kbt:movement_playlists meta.revision store result score #mpl_import_revision kbt.settings run data get storage kbt:movement_playlists meta.revision
scoreboard players add #mpl_import_revision kbt.settings 1
execute store result storage kbt:movement_playlists meta.revision int 1 run scoreboard players get #mpl_import_revision kbt.settings
tellraw @s [{"text":"Playlist imported: ","color":"green"},{"nbt":"result.name","storage":"kbt:playlist_import","color":"aqua"}]
scoreboard players set #mpl_import kbt.settings 0
tag @a remove kbt.mpl_import_owner
data remove storage kbt:playlist_import payload
data remove storage kbt:playlist_import validated
data remove storage kbt:playlist_import queue
