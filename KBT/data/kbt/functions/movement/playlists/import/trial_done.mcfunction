scoreboard players set #mpl_import_continue kbt.settings 1
function kbt:share/import/cancel
scoreboard players set #mpl_import_continue kbt.settings 0
data modify storage kbt:playlist_import mapped_ids append from storage kbt:playlist_import current_id
data remove storage kbt:playlist_import queue[0]
function kbt:movement/playlists/import/next
