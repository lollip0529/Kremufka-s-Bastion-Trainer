data remove storage kbt:lobby_editor mode
execute if data storage kbt:route_setup creator_mode run data modify storage kbt:lobby_editor mode set from storage kbt:route_setup creator_mode
scoreboard players operation #led_tab_keep kbt.settings = #rc_list_tab kbt.settings
data modify storage kbt:route_setup creator_mode set value "route"
scoreboard players operation #rc_list_tab kbt.settings = #led_tab kbt.settings
function kbt:routes/creator/catalog/list_prepare
data modify storage kbt:lobby_editor list set from storage kbt:route_runtime list_records
scoreboard players operation #rc_list_tab kbt.settings = #led_tab_keep kbt.settings
data remove storage kbt:route_setup creator_mode
execute if data storage kbt:lobby_editor mode run data modify storage kbt:route_setup creator_mode set from storage kbt:lobby_editor mode
