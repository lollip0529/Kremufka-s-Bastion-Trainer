scoreboard players add #v1_lgap_count kbt.settings 1
data modify storage kbt:release lgap_ids append from storage kbt:release lgap_entry.id
scoreboard players set #v1_lgap_generation kbt.settings 0
execute if data storage kbt:release lgap_entry.generation store result score #v1_lgap_generation kbt.settings run data get storage kbt:release lgap_entry.generation
scoreboard players set #v1_lgap_choose kbt.settings 0
execute if score #v1_lgap_match kbt.settings > #v1_lgap_priority kbt.settings run scoreboard players set #v1_lgap_choose kbt.settings 1
execute if score #v1_lgap_match kbt.settings = #v1_lgap_priority kbt.settings if score #v1_lgap_generation kbt.settings > #v1_lgap_best kbt.settings run scoreboard players set #v1_lgap_choose kbt.settings 1
execute if score #v1_lgap_choose kbt.settings matches 1 run data modify storage kbt:release lgap_keep set from storage kbt:release lgap_entry
execute if score #v1_lgap_choose kbt.settings matches 1 run scoreboard players operation #v1_lgap_priority kbt.settings = #v1_lgap_match kbt.settings
execute if score #v1_lgap_choose kbt.settings matches 1 run scoreboard players operation #v1_lgap_best kbt.settings = #v1_lgap_generation kbt.settings
