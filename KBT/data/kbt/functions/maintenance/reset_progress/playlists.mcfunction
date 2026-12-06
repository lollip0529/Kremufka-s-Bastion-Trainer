data modify storage kbt:progress_reset current set from storage kbt:progress_reset queue[0]
data remove storage kbt:progress_reset queue[0]
execute if data storage kbt:progress_reset current.import_key run data modify storage kbt:progress_reset hide_key set from storage kbt:progress_reset current.import_key
execute if data storage kbt:progress_reset current.import_key run function kbt:maintenance/reset_progress/hide_key
execute if data storage kbt:progress_reset queue[0] run function kbt:maintenance/reset_progress/playlists
