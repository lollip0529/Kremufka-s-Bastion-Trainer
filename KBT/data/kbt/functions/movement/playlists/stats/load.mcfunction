execute unless data storage kbt:playlist_bests records run data modify storage kbt:playlist_bests records set value []
data modify storage kbt:playlist_stats record set value {best:2147483647,recent:[]}
data modify storage kbt:playlist_stats record.key set from storage kbt:playlist_stats key
data modify storage kbt:playlist_stats queue set from storage kbt:playlist_bests records
data modify storage kbt:playlist_stats kept set value []
execute if data storage kbt:playlist_stats queue[0] run function kbt:movement/playlists/stats/scan
