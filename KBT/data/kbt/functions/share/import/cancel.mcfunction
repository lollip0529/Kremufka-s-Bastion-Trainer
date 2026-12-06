schedule clear kbt:share/import/generate
execute if score #mpl_import kbt.settings matches 1 unless score #mpl_import_continue kbt.settings matches 1 run function kbt:movement/playlists/import/abort
tag @a remove kbt.share_binder
scoreboard players set #sh_work kbt.settings 0
data remove storage kbt:share importing
data remove storage kbt:share record
data remove storage kbt:share recipe
data remove storage kbt:share old_layout
data remove storage kbt:share blocks_loaded
data remove storage kbt:share blocks_name
