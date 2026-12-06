scoreboard players set #mpl_save_valid kbt.settings 1
function kbt:movement/playlists/allocate
execute if score #mpl_save_valid kbt.settings matches 1 run function kbt:movement/playlists/import/commit
execute unless score #mpl_save_valid kbt.settings matches 1 run function kbt:movement/playlists/import/abort
