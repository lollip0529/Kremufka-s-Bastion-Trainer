tellraw @a[tag=kbt.mpl_import_owner] {"text":"Playlist import stopped The playlist was not saved Previously rebuilt trials were kept","color":"yellow"}
scoreboard players set #mpl_import kbt.settings 0
tag @a remove kbt.mpl_import_owner
data remove storage kbt:playlist_import payload
data remove storage kbt:playlist_import validated
data remove storage kbt:playlist_import queue
data remove storage kbt:playlist_import mapped_ids
