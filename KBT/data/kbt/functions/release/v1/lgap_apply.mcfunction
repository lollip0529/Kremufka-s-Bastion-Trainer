data modify storage kbt:release lgap_duplicate_backup.records set from storage kbt:routes records
data modify storage kbt:release lgap_duplicate_backup.favorites set from storage kbt:route_favorites records
data modify storage kbt:release lgap_keep.source set value 0
data modify storage kbt:release lgap_keep.promoted set value 1b
data modify storage kbt:release lgap_keep.share set value [I;1483557885,829051784,-1663120184,534960527]
data remove storage kbt:routes records[{name:"L gap",ready:1b,share:[I;1476968716,-758692068,-1395682429,-799683045],layout:{mode:"snapshot",schema:1}}]
data remove storage kbt:routes records[{name:"L gap",ready:1b,share:[I;1483557885,829051784,-1663120184,534960527],layout:{mode:"snapshot",schema:1}}]
data modify storage kbt:routes records append from storage kbt:release lgap_keep
data modify storage kbt:release lgap_favorites_queue set value []
execute if data storage kbt:route_favorites records run data modify storage kbt:release lgap_favorites_queue set from storage kbt:route_favorites records
data modify storage kbt:release lgap_favorites_result set value []
scoreboard players set #v1_lgap_fav_written kbt.settings 0
execute if data storage kbt:release lgap_favorites_queue[0] run function kbt:release/v1/lgap_favorite
data modify storage kbt:route_favorites records set from storage kbt:release lgap_favorites_result
data remove storage kbt:release lgap_favorites_queue
data remove storage kbt:release lgap_favorites_result
data remove storage kbt:release lgap_favorite
data remove storage kbt:release lgap_favorite_ids
scoreboard players add #rb_fav_rev kbt.settings 1
function kbt:routes/catalog_changed
