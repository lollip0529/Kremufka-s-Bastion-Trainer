data modify storage kbt:fake_warp path prepend value {pos:[]}
data modify storage kbt:fake_warp path[0].pos set from entity @s Pos
scoreboard players operation #fw_trace_id kbt.settings = @s kbt.fw_parent
function kbt:fake_warp/trace
