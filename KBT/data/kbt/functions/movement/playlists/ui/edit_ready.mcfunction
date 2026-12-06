function kbt:movement/playlists/ui/name_clear
data modify storage kbt:movement_playlists draft set from storage kbt:movement_playlists runtime.selected
data modify storage kbt:movement_playlists display_id set from storage kbt:movement_playlists draft.id
scoreboard players operation #mpl_stats_choice kbt.settings = #mv_choice kbt.settings
scoreboard players set #mv_pb_view kbt.settings -1
scoreboard players set @s kbt.mpl_tier 0
scoreboard players set #mpl_ui_tab kbt.settings 1
scoreboard players set #mpl_ui_page kbt.settings 1
function kbt:movement/playlists/ui/build
