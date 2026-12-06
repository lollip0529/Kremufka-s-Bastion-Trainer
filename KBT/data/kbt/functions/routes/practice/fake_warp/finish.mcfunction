data modify storage kbt:route_warp entry set value {key:{},positions:[]}
data modify storage kbt:route_warp entry.key set from storage kbt:route_warp key
data modify storage kbt:route_warp entry.positions set from storage kbt:fake_warp results
data modify storage kbt:route_warp records append from storage kbt:route_warp entry
execute if data storage kbt:route_warp records[16] run data remove storage kbt:route_warp records[0]
execute store result score #rw_resume kbt.settings run data get storage kbt:route_warp resume
scoreboard players set #rp_warp_wait kbt.settings 0
scoreboard players set #fw_context kbt.settings 0
function kbt:routes/practice/fake_warp/restore_owner
function kbt:routes/practice/fake_warp/resume
