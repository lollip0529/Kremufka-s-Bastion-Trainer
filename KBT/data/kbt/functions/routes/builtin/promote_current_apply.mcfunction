data modify storage kbt:route_builtin promotion_backup.records set from storage kbt:routes records
data modify storage kbt:route_builtin promotion_backup.favorites set from storage kbt:route_favorites records
data modify storage kbt:routes records[{source:1}].promoted set value 1b
data modify storage kbt:routes records[{source:1}].source set value 0
data modify storage kbt:route_favorites records[{source:1}].source set value 0
data modify storage kbt:route_builtin promoted_current set value 1b
scoreboard players set #rb_source kbt.settings 0
scoreboard players add #rb_fav_rev kbt.settings 1
function kbt:routes/catalog_changed
