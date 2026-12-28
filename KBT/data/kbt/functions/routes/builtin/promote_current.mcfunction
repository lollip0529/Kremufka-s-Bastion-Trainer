execute if score #ki_busy kbt.settings matches 1 run schedule function kbt:routes/builtin/promote_current 1t replace
execute unless score #ki_busy kbt.settings matches 1 unless data storage kbt:route_builtin promoted_current if data storage kbt:routes records[{source:1}] run function kbt:routes/builtin/promote_current_apply
