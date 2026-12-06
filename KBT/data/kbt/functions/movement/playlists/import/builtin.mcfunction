data modify storage kbt:playlist_import mapped_ids append from storage kbt:playlist_import queue[0].id
data remove storage kbt:playlist_import queue[0]
function kbt:movement/playlists/import/next
