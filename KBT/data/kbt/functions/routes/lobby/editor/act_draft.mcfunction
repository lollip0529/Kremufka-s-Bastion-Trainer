data modify storage kbt:lobby_editor keep.draft_choices set value []
data modify storage kbt:lobby_editor keep.draft_choices set from storage kbt:route_runtime draft_choices
data modify storage kbt:lobby_editor keep.draft_slots set value []
data modify storage kbt:lobby_editor keep.draft_slots set from storage kbt:route_runtime draft_slots
data modify storage kbt:route_runtime draft_choices set value []
data modify storage kbt:route_runtime draft_slots set value []
data modify storage kbt:route_runtime draft_choices append from storage kbt:lobby_editor selected
data modify storage kbt:route_runtime draft_slots append from storage kbt:lobby_editor view.slot
execute if score #led_run kbt.settings matches 1 run scoreboard players set @s kbt.rc_menu 131
execute if score #led_run kbt.settings matches 2 run scoreboard players set @s kbt.rc_menu 180
execute if score #led_run kbt.settings matches 3 run scoreboard players set @s kbt.rc_menu 141
execute if score #led_run kbt.settings matches 1 run function kbt:routes/creator/drafts/open
execute if score #led_run kbt.settings matches 2 run function kbt:share/draft/export
execute if score #led_run kbt.settings matches 3 run function kbt:routes/creator/drafts/delete
scoreboard players set @s kbt.rc_menu 0
scoreboard players enable @s kbt.rc_menu
data modify storage kbt:route_runtime draft_choices set from storage kbt:lobby_editor keep.draft_choices
data modify storage kbt:route_runtime draft_slots set from storage kbt:lobby_editor keep.draft_slots
