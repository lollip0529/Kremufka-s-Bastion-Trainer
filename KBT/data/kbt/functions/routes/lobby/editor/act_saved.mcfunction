data modify storage kbt:lobby_editor keep.list_choices set value []
data modify storage kbt:lobby_editor keep.list_choices set from storage kbt:route_runtime list_choices
data modify storage kbt:route_runtime list_choices set value []
data modify storage kbt:route_runtime list_choices append from storage kbt:lobby_editor selected
execute if score #led_run kbt.settings matches 1 run scoreboard players set @s kbt.rc_pick 1
execute if score #led_run kbt.settings matches 2 run scoreboard players set @s kbt.rc_pick 21
execute if score #led_run kbt.settings matches 3 run scoreboard players set @s kbt.rc_pick 11
function kbt:routes/creator/catalog/pick
scoreboard players set @s kbt.rc_pick 0
data modify storage kbt:route_runtime list_choices set from storage kbt:lobby_editor keep.list_choices
