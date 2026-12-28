schedule clear kbt:routes/builtin/promote_current
schedule clear kbt:routes/builtin/clear_for_reimport
data modify storage kbt:route_builtin cleared_for_reimport set value 1b
execute if score #ki_busy kbt.settings matches 1 run schedule function kbt:routes/builtin/promote_batch 1t replace
execute unless score #ki_busy kbt.settings matches 1 if data storage kbt:route_batch state{active:1b} run schedule function kbt:routes/builtin/promote_batch 1t replace
execute if data storage kbt:release v1_pending run schedule function kbt:routes/builtin/promote_batch 1t replace
execute unless score #ki_busy kbt.settings matches 1 unless data storage kbt:route_batch state{active:1b} unless data storage kbt:release v1_pending run function kbt:routes/builtin/promote_batch_check
