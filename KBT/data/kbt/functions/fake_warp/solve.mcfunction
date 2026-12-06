data modify storage kbt:fake_warp path set value []
scoreboard players operation #fw_trace_id kbt.settings = @s kbt.fw_id
function kbt:fake_warp/trace
scoreboard players set #fw_state kbt.settings 3
