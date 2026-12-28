schedule clear kbt:routes/builtin/promote_current
execute unless data storage kbt:route_builtin cleared_for_reimport if score #ki_busy kbt.settings matches 1 run schedule function kbt:routes/builtin/clear_for_reimport 1t replace
execute unless data storage kbt:route_builtin cleared_for_reimport unless score #ki_busy kbt.settings matches 1 run function kbt:routes/builtin/clear
