execute as @a[tag=kbt.fw_owner] run function kbt:routes/practice/fake_warp/restore_owner
scoreboard players set #rp_warp_wait kbt.settings 0
scoreboard players set #rp_active kbt.settings 0
scoreboard players set #rt_state kbt.settings 0
scoreboard players set #rt_eligible kbt.settings 0
scoreboard players set #ph_enabled kbt.settings 0
scoreboard players set #mv_pb_eligible kbt.settings 0
function kbt:movement/playlist/cancel
data remove storage kbt:route_warp resume
