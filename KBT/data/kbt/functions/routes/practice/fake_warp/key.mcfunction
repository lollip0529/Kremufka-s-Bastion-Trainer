data modify storage kbt:route_warp key set value {v:2,route_id:0,phase:1,warp:0,piglins:0,hoglins:0,definition:{}}
data modify storage kbt:route_warp key.route_id set from storage kbt:route_practice route.id
execute store result storage kbt:route_warp key.warp int 1 run scoreboard players get #rp_run_warp kbt.settings
execute store result storage kbt:route_warp key.piglins int 1 run scoreboard players get #rp_run_piglins kbt.settings
execute store result storage kbt:route_warp key.hoglins int 1 run scoreboard players get #rp_run_hoglins kbt.settings
scoreboard players set #rw_phase kbt.settings 1
execute if score #rw_resume kbt.settings matches 1 if data storage kbt:route_practice next_phase store result score #rw_phase kbt.settings run data get storage kbt:route_practice next_phase
execute if score #rw_resume kbt.settings matches 2 run scoreboard players operation #rw_phase kbt.settings = #rp_phase kbt.settings
execute if score #rw_resume kbt.settings matches 2 unless data storage kbt:route_practice phase_retry run scoreboard players add #rw_phase kbt.settings 1
execute store result storage kbt:route_warp key.phase int 1 run scoreboard players get #rw_phase kbt.settings
data modify storage kbt:route_identity input set from storage kbt:route_practice route
function kbt:routes/identity/build
data modify storage kbt:route_warp key.definition set from storage kbt:route_identity value
execute unless data storage kbt:route_warp records run data modify storage kbt:route_warp records set value []
data modify storage kbt:route_warp queue set from storage kbt:route_warp records
data remove storage kbt:route_warp positions
scoreboard players set #rw_found kbt.settings 0
execute if data storage kbt:route_warp queue[0] run function kbt:routes/practice/fake_warp/scan
execute if score #rw_found kbt.settings matches 1 run function kbt:routes/practice/fake_warp/replay
execute if score #rw_found kbt.settings matches 0 run function kbt:routes/practice/fake_warp/begin
