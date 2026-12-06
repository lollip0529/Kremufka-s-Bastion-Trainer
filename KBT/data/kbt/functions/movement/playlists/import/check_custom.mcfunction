execute at @s run summon minecraft:area_effect_cloud ~ ~ ~ {Tags:["kbt.playlist_uuid_new"],Duration:20}
execute unless data storage kbt:playlist_import current.share run data modify storage kbt:playlist_import current.share set from entity @e[type=minecraft:area_effect_cloud,tag=kbt.playlist_uuid_new,limit=1] UUID
kill @e[type=minecraft:area_effect_cloud,tag=kbt.playlist_uuid_new]
data modify storage kbt:route_practice candidate set from storage kbt:playlist_import current
data modify storage kbt:share payload set value {v:1}
function kbt:share/import/validate
data modify storage kbt:share payload set from storage kbt:playlist_import payload
execute if score #sh_ok kbt.settings matches 1 if score #mpl_import_id kbt.settings matches 1..90000 run scoreboard players set #mpl_import_record kbt.settings 1
execute if score #mpl_import_record kbt.settings matches 1 run data modify storage kbt:playlist_import current set from storage kbt:route_practice candidate
execute store result storage kbt:playlist_import current.id int 1 run scoreboard players get #mpl_import_id kbt.settings
