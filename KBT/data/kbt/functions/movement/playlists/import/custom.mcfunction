data modify storage kbt:share record set from storage kbt:playlist_import queue[0]
data modify storage kbt:share record.shared_import set value 1b
data modify storage kbt:share record.ready set value 1b
data modify storage kbt:share record.layout set value {mode:"unbound"}
scoreboard players set #sh_id kbt.settings 0
function kbt:share/import/new_id
execute unless score #sh_id kbt.settings matches 1..90000 run function kbt:movement/playlists/import/abort
execute if score #mpl_import kbt.settings matches 1 store result storage kbt:playlist_import current_id int 1 run scoreboard players get #sh_id kbt.settings
execute if score #mpl_import kbt.settings matches 1 run function kbt:share/import/store
