data modify storage kbt:actionbar parts set value []
data modify storage kbt:actionbar part set value '[{"text":"Time: ","color":"gold"},{"storage":"kbt:general_timer","nbt":"display.pad_min"},{"score":{"name":"#gp_minutes","objective":"kbt.settings"}},{"text":":"},{"storage":"kbt:general_timer","nbt":"display.pad_sec"},{"score":{"name":"#gp_seconds","objective":"kbt.settings"}},{"text":"."},{"storage":"kbt:general_timer","nbt":"display.pad_ms"},{"score":{"name":"#gp_millis","objective":"kbt.settings"}}]'
execute unless score #actionbar_timer kbt.settings matches 0 run function kbt:actionbar/add
execute if score #gold_show kbt.settings matches 1 run function kbt:actionbar/gold
function kbt:actionbar/show
