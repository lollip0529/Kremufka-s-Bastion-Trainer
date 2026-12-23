execute unless data storage kbt:route_favorites records run data modify storage kbt:route_favorites records set value []
execute unless score #rb_fav_filter kbt.settings matches 0..1 run scoreboard players set #rb_fav_filter kbt.settings 0
execute unless score #rb_fav_rev kbt.settings matches 0.. run scoreboard players set #rb_fav_rev kbt.settings 0
