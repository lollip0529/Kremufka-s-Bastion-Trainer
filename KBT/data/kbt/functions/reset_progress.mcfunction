function kbt:maintenance/reset_progress/stop
execute unless data storage kbt:progress_reset hidden_keys run data modify storage kbt:progress_reset hidden_keys set value []
data modify storage kbt:progress_reset queue set value []
execute if data storage kbt:imports runtime.raw run data modify storage kbt:progress_reset queue set from storage kbt:imports runtime.raw
execute if data storage kbt:imports runtime.staged run data modify storage kbt:progress_reset queue append from storage kbt:imports runtime.staged[]
execute if data storage kbt:imports registry run data modify storage kbt:progress_reset queue append from storage kbt:imports registry[]
execute if data storage kbt:progress_reset queue[0] run function kbt:maintenance/reset_progress/imports
data modify storage kbt:progress_reset queue set value []
execute if data storage kbt:routes records run data modify storage kbt:progress_reset queue set from storage kbt:routes records
data modify storage kbt:progress_reset kept set value []
execute if data storage kbt:progress_reset queue[0] run function kbt:maintenance/reset_progress/routes
data modify storage kbt:routes records set from storage kbt:progress_reset kept
data modify storage kbt:progress_reset queue set value []
execute if data storage kbt:movement_playlists records run data modify storage kbt:progress_reset queue set from storage kbt:movement_playlists records
execute if data storage kbt:progress_reset queue[0] run function kbt:maintenance/reset_progress/playlists
function kbt:maintenance/reset_progress/clear
function kbt:routes/catalog_changed
scoreboard players set #rb_pb_dirty kbt.settings 1
scoreboard players set #mv_pb_view kbt.settings -1
execute in minecraft:the_nether run function kbt:movement/playlist/pb/render
tellraw @a {"text":"Progress reset: all PBs, drafts, Custom/Imported routes and playlists removed. Saved Movement Trials kept.","color":"gold"}
