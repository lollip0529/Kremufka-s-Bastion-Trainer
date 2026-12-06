data modify storage kbt:playlist_stats key set value {playlist_id:0,trial_ids:[],definitions:[]}
data modify storage kbt:playlist_stats key.playlist_id set from storage kbt:playlist_stats playlist.id
data modify storage kbt:playlist_stats key.trial_ids set from storage kbt:playlist_stats playlist.trial_ids
data modify storage kbt:playlist_stats key_queue set from storage kbt:playlist_stats playlist.trial_ids
execute if data storage kbt:playlist_stats key_queue[0] run function kbt:movement/playlists/stats/key_next
