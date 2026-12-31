data modify storage kbt:actionbar parts set value []
data modify storage kbt:actionbar part set value '[{"text":"Time ","color":"gold"},{"storage":"kbt:route_timer","nbt":"display.pad_min"},{"score":{"objective":"kbt.settings","name":"#rt_minutes"}},{"text":":"},{"storage":"kbt:route_timer","nbt":"display.pad_sec"},{"score":{"objective":"kbt.settings","name":"#rt_seconds"}},{"text":"."},{"storage":"kbt:route_timer","nbt":"display.pad_ms"},{"score":{"objective":"kbt.settings","name":"#rt_millis"}}]'
execute unless score #actionbar_timer kbt.settings matches 0 run function kbt:actionbar/add
execute if data storage kbt:route_timer display.locator unless data storage kbt:route_timer display{locator:'{"text":""}'} run function kbt:actionbar/locator
execute unless score #mv_playlist kbt.settings matches 1 unless score #rp_steps_left kbt.settings matches 0 run function kbt:actionbar/steps
execute unless score #mv_playlist kbt.settings matches 1 if data storage kbt:route_timer display.status unless data storage kbt:route_timer display{status:""} run function kbt:actionbar/status
execute if score #gold_show kbt.settings matches 1 run function kbt:actionbar/gold
execute as @a[tag=kbt.rp_runner] run function kbt:actionbar/show
