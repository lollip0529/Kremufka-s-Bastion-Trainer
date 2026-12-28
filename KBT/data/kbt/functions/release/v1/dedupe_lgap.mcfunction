scoreboard players set #v1_lgap_ready kbt.settings 1
execute if score #ki_busy kbt.settings matches 1 run scoreboard players set #v1_lgap_ready kbt.settings 0
execute if score #sh_work kbt.settings matches 1.. run scoreboard players set #v1_lgap_ready kbt.settings 0
execute if score #rp_job kbt.settings matches 1.. run scoreboard players set #v1_lgap_ready kbt.settings 0
execute if score #rp_active kbt.settings matches 1.. run scoreboard players set #v1_lgap_ready kbt.settings 0
execute if data storage kbt:route_batch state{active:1b} run scoreboard players set #v1_lgap_ready kbt.settings 0
execute if data storage kbt:release v1_pending run scoreboard players set #v1_lgap_ready kbt.settings 0
execute if score #v1_lgap_ready kbt.settings matches 0 run schedule function kbt:release/v1/dedupe_lgap 20t replace
execute if score #v1_lgap_ready kbt.settings matches 1 run function kbt:release/v1/lgap_begin
