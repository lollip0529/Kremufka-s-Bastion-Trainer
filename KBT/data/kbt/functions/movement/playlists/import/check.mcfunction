data modify storage kbt:playlist_import payload set from storage kbt:share payload
data modify storage kbt:playlist_import queue set value []
data modify storage kbt:playlist_import ids set value []
data modify storage kbt:playlist_import validated set value []
execute if data storage kbt:playlist_import payload.records run data modify storage kbt:playlist_import queue set from storage kbt:playlist_import payload.records
execute if data storage kbt:playlist_import payload.playlist.trial_ids run data modify storage kbt:playlist_import ids set from storage kbt:playlist_import payload.playlist.trial_ids
scoreboard players set #mpl_import_valid kbt.settings 1
scoreboard players set #mpl_import_name kbt.settings 0
execute if data storage kbt:playlist_import payload.playlist.name store result score #mpl_import_name kbt.settings run data get storage kbt:playlist_import payload.playlist.name
execute unless score #mpl_import_name kbt.settings matches 1..64 run scoreboard players set #mpl_import_valid kbt.settings 0
execute unless data storage kbt:playlist_import queue[0] run scoreboard players set #mpl_import_valid kbt.settings 0
execute if data storage kbt:playlist_import queue[256] run scoreboard players set #mpl_import_valid kbt.settings 0
execute if score #mpl_import_valid kbt.settings matches 1 run function kbt:movement/playlists/import/check_next
execute if data storage kbt:playlist_import ids[0] run scoreboard players set #mpl_import_valid kbt.settings 0
execute if score #mpl_import_valid kbt.settings matches 1 run function kbt:movement/playlists/import/begin
execute unless score #mpl_import_valid kbt.settings matches 1 run tellraw @s {"text":"Invalid playlist archive Check its name, unique trial IDs, Built-in availability and Custom generation recipes (1-256 trials)","color":"red"}
execute unless score #mpl_import_valid kbt.settings matches 1 run data remove storage kbt:playlist_import payload
