tag @e[tag=kbt.fw_trace] remove kbt.fw_trace
execute as @e[tag=kbt.fw_node] if score @s kbt.fw_id = #fw_trace_id kbt.settings run tag @s add kbt.fw_trace
execute as @e[tag=kbt.fw_trace,limit=1] if score @s kbt.fw_parent matches 0.. run function kbt:fake_warp/trace_node
