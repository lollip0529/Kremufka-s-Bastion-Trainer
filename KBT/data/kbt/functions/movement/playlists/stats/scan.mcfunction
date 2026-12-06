data modify storage kbt:playlist_stats item set from storage kbt:playlist_stats queue[0]
data remove storage kbt:playlist_stats queue[0]
data modify storage kbt:playlist_stats compare set from storage kbt:playlist_stats item.key
execute store success score #mpl_stats_different kbt.settings run data modify storage kbt:playlist_stats compare set from storage kbt:playlist_stats key
execute if score #mpl_stats_different kbt.settings matches 0 run data modify storage kbt:playlist_stats record set from storage kbt:playlist_stats item
execute unless score #mpl_stats_different kbt.settings matches 0 run data modify storage kbt:playlist_stats kept append from storage kbt:playlist_stats item
execute if data storage kbt:playlist_stats queue[0] run function kbt:movement/playlists/stats/scan
