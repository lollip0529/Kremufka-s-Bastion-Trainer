execute if score #mpl_import kbt.settings matches 1 unless data storage kbt:playlist_import queue[0] run function kbt:movement/playlists/import/finish
execute if score #mpl_import kbt.settings matches 1 if data storage kbt:playlist_import queue[0] run data modify storage kbt:playlist_import current_run set from storage kbt:playlist_import queue[0]
execute if score #mpl_import kbt.settings matches 1 if data storage kbt:playlist_import current_run{source:1} run function kbt:movement/playlists/import/custom
execute if score #mpl_import kbt.settings matches 1 if data storage kbt:playlist_import current_run{source:0} run function kbt:movement/playlists/import/builtin
