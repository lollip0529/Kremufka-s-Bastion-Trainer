data modify storage kbt:lobby_editor queue set from storage kbt:lobby_editor choices
execute if score #led_skip kbt.settings matches 1.. if data storage kbt:lobby_editor queue[0] run function kbt:routes/lobby/editor/skip
execute if data storage kbt:lobby_editor queue[0] store result score #led_sel_slot kbt.settings run data get storage kbt:lobby_editor queue[0].slot
execute if data storage kbt:lobby_editor queue[0] store result score #led_sel_id kbt.settings run data get storage kbt:lobby_editor queue[0].id
scoreboard players set #led_book_page kbt.settings 0
scoreboard players set #led_dirty kbt.settings 1
