schedule clear kbt:routes/builtin/promote_batch
schedule clear kbt:routes/builtin/clear_for_reimport
schedule clear kbt:routes/builtin/promote_current
execute if score #ki_busy kbt.settings matches 1 run schedule function kbt:release/v1/init 1t replace
execute unless score #ki_busy kbt.settings matches 1 unless data storage kbt:release v1_installed unless data storage kbt:release v1_pending if data storage kbt:routes records[{name:"Wagyu",source:1,share:[I;1476968716,-758692068,-1395682429,-799683045]}] run function kbt:release/v1/prepare
execute unless score #ki_busy kbt.settings matches 1 unless data storage kbt:release v1_installed unless data storage kbt:release v1_pending if data storage kbt:routes records[{name:"L gap",source:1,share:[I;1476968716,-758692068,-1395682429,-799683045]}] run function kbt:release/v1/prepare
execute unless score #ki_busy kbt.settings matches 1 if data storage kbt:release v1_pending run function kbt:release/v1/resume
execute unless score #ki_busy kbt.settings matches 1 run function kbt:routes/builtin/promote_batch
function kbt:release/v1/dedupe_lgap
