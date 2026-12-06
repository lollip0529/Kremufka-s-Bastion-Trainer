data modify storage kbt:playlist_import current set from storage kbt:playlist_import queue[0]
scoreboard players set #mpl_import_id kbt.settings 0
scoreboard players set #mpl_import_expected kbt.settings 0
execute store result score #mpl_import_id kbt.settings run data get storage kbt:playlist_import current.id
execute if data storage kbt:playlist_import ids[0] store result score #mpl_import_expected kbt.settings run data get storage kbt:playlist_import ids[0]
execute unless score #mpl_import_id kbt.settings matches 1..1999999 run scoreboard players set #mpl_import_valid kbt.settings 0
execute unless score #mpl_import_id kbt.settings = #mpl_import_expected kbt.settings run scoreboard players set #mpl_import_valid kbt.settings 0
data modify storage kbt:playlist_import seen_queue set from storage kbt:playlist_import validated
execute if data storage kbt:playlist_import seen_queue[0] run function kbt:movement/playlists/import/check_duplicate
scoreboard players set #mpl_import_record kbt.settings 0
execute if data storage kbt:playlist_import current{source:0,mode:"movement"} run function kbt:movement/playlists/import/check_builtin
execute if data storage kbt:playlist_import current{source:1,mode:"movement"} run function kbt:movement/playlists/import/check_custom
execute unless score #mpl_import_record kbt.settings matches 1 run scoreboard players set #mpl_import_valid kbt.settings 0
execute if score #mpl_import_valid kbt.settings matches 1 run data modify storage kbt:playlist_import validated append from storage kbt:playlist_import current
data remove storage kbt:playlist_import queue[0]
data remove storage kbt:playlist_import ids[0]
execute if score #mpl_import_valid kbt.settings matches 1 if data storage kbt:playlist_import queue[0] run function kbt:movement/playlists/import/check_next
