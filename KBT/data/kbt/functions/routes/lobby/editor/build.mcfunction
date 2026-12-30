scoreboard players set #led_dirty kbt.settings 0
scoreboard players operation #led_seen_rev kbt.settings = #led_rev kbt.settings
data modify storage kbt:lobby_editor list set value []
data modify storage kbt:lobby_editor slots set value []
execute if score #led_tab kbt.settings matches 0..1 run function kbt:routes/lobby/editor/saved
execute if score #led_tab kbt.settings matches 2 if data storage kbt:routes draft.id unless data storage kbt:routes draft{mode:"movement"} run data modify storage kbt:lobby_editor list append from storage kbt:routes draft
execute if score #led_tab kbt.settings matches 2 if data storage kbt:routes draft.id unless data storage kbt:routes draft{mode:"movement"} run data modify storage kbt:lobby_editor slots append value 0
execute if score #led_tab kbt.settings matches 2 if data storage kbt:routes editor.backup_draft.id unless data storage kbt:routes editor.backup_draft{mode:"movement"} run data modify storage kbt:lobby_editor list append from storage kbt:routes editor.backup_draft
execute if score #led_tab kbt.settings matches 2 if data storage kbt:routes editor.backup_draft.id unless data storage kbt:routes editor.backup_draft{mode:"movement"} run data modify storage kbt:lobby_editor slots append value 1
data remove storage kbt:lobby_editor selected
data modify storage kbt:lobby_editor choices set value []
execute if data storage kbt:lobby_editor list[0] run function kbt:routes/lobby/editor/row
execute unless data storage kbt:lobby_editor selected run scoreboard players set #led_sel_id kbt.settings -1
data modify storage kbt:lobby_editor view.tab set value "Custom"
execute if score #led_tab kbt.settings matches 1 run data modify storage kbt:lobby_editor view.tab set value "Imported"
execute if score #led_tab kbt.settings matches 2 run data modify storage kbt:lobby_editor view.tab set value "Drafts"
function kbt:routes/lobby/editor/chest/render
function kbt:routes/lobby/editor/book/render
clear @a[distance=..8] minecraft:written_book{kbt_route_menu:1b}
