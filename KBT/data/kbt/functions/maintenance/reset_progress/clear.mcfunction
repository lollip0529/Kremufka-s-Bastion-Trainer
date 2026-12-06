data modify storage kbt:movement_playlists records set value []
data modify storage kbt:route_bests records set value []
data modify storage kbt:phase_bests records set value []
data modify storage kbt:playlist_bests records set value []
data remove storage kbt:route_warp records
data remove storage kbt:imports registry[{kind:"route"}]
data remove storage kbt:imports registry[{kind:"playlist"}]
data remove storage kbt:imports cache
data remove storage kbt:imports runtime
data remove storage kbt:imports entry
data remove storage kbt:routes draft
data remove storage kbt:routes editor
data remove storage kbt:movement_playlists draft
data remove storage kbt:movement_playlists runtime
data remove storage kbt:movement_playlists ui
data remove storage kbt:movement_playlists display_id
data remove storage kbt:movement_playlists selected_id
data remove storage kbt:movement_playlists last_saved_id
data remove storage kbt:route_timer last_run
data remove storage kbt:route_timer session
data remove storage kbt:route_timer pb_record
data remove storage kbt:route_timer pb_result
data remove storage kbt:route_timer pb_queue
data remove storage kbt:route_timer pb_new
data remove storage kbt:route_timer summary
data remove storage kbt:phase_stats record
data remove storage kbt:phase_stats completed
data remove storage kbt:phase_stats display
data remove storage kbt:phase_stats queue
data remove storage kbt:phase_stats kept
data remove storage kbt:phase_stats key
data remove storage kbt:phase_stats samples
data remove storage kbt:playlist_stats record
data remove storage kbt:playlist_stats queue
data remove storage kbt:playlist_stats kept
data remove storage kbt:playlist_stats key
data remove storage kbt:playlist_stats playlist
data remove storage kbt:playlist_stats sample
data remove storage kbt:playlist_stats definition
data remove storage kbt:playlist_stats key_queue
data remove storage kbt:route_practice route
data remove storage kbt:route_practice job_record
data remove storage kbt:route_practice candidate
data remove storage kbt:route_practice bound
data remove storage kbt:route_practice phase
data remove storage kbt:route_practice next_phase
data remove storage kbt:route_practice edit_after_restore
data remove storage kbt:route_practice open_editor_after_bind
data remove storage kbt:route_setup chosen
data remove storage kbt:route_setup edit_generation
data remove storage kbt:route_runtime write_record
data remove storage kbt:route_runtime found
data remove storage kbt:route_runtime catalog_result
data remove storage kbt:route_runtime catalog_queue
data remove storage kbt:route_runtime preview_queue
data remove storage kbt:movement_playlist session
data remove storage kbt:movement_playlist last_result
data remove storage kbt:movement_playlist pool
data remove storage kbt:movement_playlist queue
data remove storage kbt:route_browser selected
data remove storage kbt:route_browser matches
data remove storage kbt:route_browser queue
data remove storage kbt:route_browser choices
data remove storage kbt:route_browser ui
data remove storage kbt:movement_specific session
data remove storage kbt:route_text pending
data remove storage kbt:route_move session
data remove storage kbt:route_edit selection
data remove storage kbt:savestate draft
data remove storage kbt:share payload
data remove storage kbt:share recipe
data remove storage kbt:share record
data remove storage kbt:share old_layout
data remove storage kbt:share importing
data remove storage kbt:playlist_import payload
data remove storage kbt:playlist_import validated
data remove storage kbt:playlist_import queue
data remove storage kbt:playlist_export payload
data remove storage kbt:playlist_export queue
data remove storage kbt:playlist_export record
data remove storage kbt:pb_backup reset_20261126
data remove storage kbt:progress_reset queue
data remove storage kbt:progress_reset kept
data remove storage kbt:progress_reset current
data remove storage kbt:progress_reset hide_key
data remove storage kbt:progress_reset hidden_entry
scoreboard players set b0 kbt.mv_pb 0
scoreboard players set b1 kbt.mv_pb 0
scoreboard players set b2 kbt.mv_pb 0
scoreboard players set b3 kbt.mv_pb 0
scoreboard players set #rt_best kbt.settings 0
scoreboard players set #rt_found kbt.settings 0
scoreboard players set #rt_new_pb kbt.settings 0
scoreboard players set #rt_summary_pb kbt.settings 0
scoreboard players set #ph_best kbt.settings 0
scoreboard players set #ph_summary_new_pb kbt.settings 0
scoreboard players set #mv_new_pb kbt.settings 0
scoreboard players set #rc_confirm kbt.settings 0
