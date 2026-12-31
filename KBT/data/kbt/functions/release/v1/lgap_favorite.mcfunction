data modify storage kbt:release lgap_favorite set from storage kbt:release lgap_favorites_queue[0]
data modify storage kbt:release lgap_favorite_ids set from storage kbt:release lgap_ids
scoreboard players set #v1_lgap_fav_id kbt.settings -1
execute if data storage kbt:release lgap_favorite.id store result score #v1_lgap_fav_id kbt.settings run data get storage kbt:release lgap_favorite.id
scoreboard players set #v1_lgap_fav_found kbt.settings 0
execute unless data storage kbt:release lgap_favorite.import_key if data storage kbt:release lgap_favorite_ids[0] run function kbt:release/v1/lgap_favorite_id
execute if score #v1_lgap_fav_found kbt.settings matches 1 run data modify storage kbt:release lgap_favorite.id set from storage kbt:release lgap_keep.id
execute if score #v1_lgap_fav_found kbt.settings matches 1 run data modify storage kbt:release lgap_favorite.source set value 0
scoreboard players set #v1_lgap_fav_append kbt.settings 1
execute if score #v1_lgap_fav_found kbt.settings matches 1 if score #v1_lgap_fav_written kbt.settings matches 1 run scoreboard players set #v1_lgap_fav_append kbt.settings 0
execute if score #v1_lgap_fav_append kbt.settings matches 1 run data modify storage kbt:release lgap_favorites_result append from storage kbt:release lgap_favorite
execute if score #v1_lgap_fav_found kbt.settings matches 1 run scoreboard players set #v1_lgap_fav_written kbt.settings 1
data remove storage kbt:release lgap_favorites_queue[0]
execute if data storage kbt:release lgap_favorites_queue[0] run function kbt:release/v1/lgap_favorite
