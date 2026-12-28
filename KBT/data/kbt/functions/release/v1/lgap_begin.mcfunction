data modify storage kbt:release lgap_queue set value []
execute if data storage kbt:routes records run data modify storage kbt:release lgap_queue set from storage kbt:routes records
data modify storage kbt:release lgap_ids set value []
data remove storage kbt:release lgap_keep
scoreboard players set #v1_lgap_count kbt.settings 0
scoreboard players set #v1_lgap_priority kbt.settings 0
scoreboard players set #v1_lgap_best kbt.settings -1
execute if data storage kbt:release lgap_queue[0] run function kbt:release/v1/lgap_scan
scoreboard players set #v1_lgap_needed kbt.settings 0
execute if score #v1_lgap_count kbt.settings matches 2.. run scoreboard players set #v1_lgap_needed kbt.settings 1
execute if data storage kbt:release lgap_keep{source:1} run scoreboard players set #v1_lgap_needed kbt.settings 1
execute if data storage kbt:release lgap_keep unless data storage kbt:release lgap_keep{promoted:1b} run scoreboard players set #v1_lgap_needed kbt.settings 1
execute if data storage kbt:release lgap_keep unless data storage kbt:release lgap_keep{share:[I;1483557885,829051784,-1663120184,534960527]} run scoreboard players set #v1_lgap_needed kbt.settings 1
execute if score #v1_lgap_needed kbt.settings matches 1 run function kbt:release/v1/lgap_apply
data remove storage kbt:release lgap_queue
data remove storage kbt:release lgap_ids
data remove storage kbt:release lgap_keep
data remove storage kbt:release lgap_entry
