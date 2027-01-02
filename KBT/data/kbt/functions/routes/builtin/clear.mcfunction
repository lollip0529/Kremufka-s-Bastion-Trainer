data modify storage kbt:route_builtin removal_backup.records set from storage kbt:routes records
data modify storage kbt:route_builtin removal_backup.favorites set from storage kbt:route_favorites records
data remove storage kbt:routes records[{source:0}]
data remove storage kbt:route_favorites records[{source:0}]
data modify storage kbt:route_builtin cleared_for_reimport set value 1b
data modify storage kbt:route_builtin promoted_current set value 1b
scoreboard players add #rb_fav_rev kbt.settings 1
function kbt:routes/catalog_changed
