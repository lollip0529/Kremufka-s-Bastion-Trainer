data modify storage kbt:release lgap_entry set from storage kbt:release lgap_queue[0]
scoreboard players set #v1_lgap_match kbt.settings 0
execute if data storage kbt:release lgap_entry{name:"L gap",ready:1b,share:[I;1476968716,-758692068,-1395682429,-799683045],layout:{mode:"snapshot",schema:1}} run scoreboard players set #v1_lgap_match kbt.settings 1
execute if data storage kbt:release lgap_entry{name:"L gap",ready:1b,share:[I;1483557885,829051784,-1663120184,534960527],layout:{mode:"snapshot",schema:1}} run scoreboard players set #v1_lgap_match kbt.settings 2
execute if score #v1_lgap_match kbt.settings matches 1.. run function kbt:release/v1/lgap_candidate
data remove storage kbt:release lgap_queue[0]
execute if data storage kbt:release lgap_queue[0] run function kbt:release/v1/lgap_scan
