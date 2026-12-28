execute store result score #v1_lgap_fav_check kbt.settings run data get storage kbt:release lgap_favorite_ids[0]
execute if score #v1_lgap_fav_check kbt.settings = #v1_lgap_fav_id kbt.settings run scoreboard players set #v1_lgap_fav_found kbt.settings 1
data remove storage kbt:release lgap_favorite_ids[0]
execute if score #v1_lgap_fav_found kbt.settings matches 0 if data storage kbt:release lgap_favorite_ids[0] run function kbt:release/v1/lgap_favorite_id
