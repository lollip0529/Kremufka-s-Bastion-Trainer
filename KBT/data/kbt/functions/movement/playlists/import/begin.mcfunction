scoreboard players set #mpl_import kbt.settings 1
scoreboard players set #mpl_import_continue kbt.settings 0
tag @s add kbt.mpl_import_owner
data modify storage kbt:playlist_import queue set from storage kbt:playlist_import validated
data modify storage kbt:playlist_import mapped_ids set value []
tellraw @s {"text":"Importing playlist Custom trials will be rebuilt before the playlist is saved","color":"aqua"}
function kbt:movement/playlists/import/next
