execute store result score #rb_revision kbt.settings run data get storage kbt:routes meta.revision
execute if score #kbt_tick20 kbt.settings matches 0 positioned -1003.5 129.4 1001.50 if entity @a[distance=..32] unless entity @e[type=minecraft:armor_stand,tag=kbt.rb_more_text,tag=kbt.rb_more_z7,distance=..0.1] run function kbt:route_browser/catalog/more_routes/create
execute unless score #rb_lobby_rev kbt.settings matches 3 if entity @e[type=minecraft:armor_stand,tag=kbt.rb_builtin_text] run function kbt:route_browser/catalog/create
execute unless score #rb_seen_rev kbt.settings = #rb_revision kbt.settings run scoreboard players set #rb_dirty kbt.settings 1
execute unless score #rb_seen_type kbt.settings = #rb_choice kbt.settings run scoreboard players set #rb_dirty kbt.settings 1
execute unless score #rb_seen_diff kbt.settings = #rb_diff kbt.settings run scoreboard players set #rb_dirty kbt.settings 1
execute unless score #rb_seen_source kbt.settings = #rb_source kbt.settings run scoreboard players set #rb_dirty kbt.settings 1
execute unless score #rb_seen_fav kbt.settings = #rb_fav_filter kbt.settings run scoreboard players set #rb_dirty kbt.settings 1
execute unless score #rb_seen_fav_rev kbt.settings = #rb_fav_rev kbt.settings run scoreboard players set #rb_dirty kbt.settings 1
execute if score #rb_dirty kbt.settings matches 1 run function kbt:route_browser/catalog/rebuild
execute if score #rb_building kbt.settings matches 1 run scoreboard players set #rb_budget kbt.settings 16
execute if score #rb_building kbt.settings matches 1 if data storage kbt:route_browser queue[0] run function kbt:route_browser/catalog/batch
execute if score #rb_building kbt.settings matches 1 unless data storage kbt:route_browser queue[0] run function kbt:route_browser/catalog/finish
execute if score #rb_pb_dirty kbt.settings matches 1 if data storage kbt:route_browser selected run function kbt:route_browser/catalog/pb
execute if score #rb_pb_dirty kbt.settings matches 1 run function kbt:route_browser/catalog/render
execute if score #rb_pb_dirty kbt.settings matches 1 run scoreboard players set #rb_book_redraw kbt.settings 1
scoreboard players set #rb_pb_dirty kbt.settings 0
execute positioned -1002.5 129 1001.5 as @p[distance=..8] run function kbt:route_browser/catalog/chest/tick
execute positioned -1002.5 129 1000.5 if entity @a[distance=..8] run function kbt:route_browser/catalog/book/tick
execute as @a[scores={kbt.rb_info=11..12}] run function kbt:route_browser/catalog/info/navigate
scoreboard players set @a[scores={kbt.rb_info=1..}] kbt.rb_info 0
execute unless score #rb_seen_warp kbt.settings = #fake_warp kbt.settings run scoreboard players set #rb_pb_dirty kbt.settings 1
scoreboard players operation #rb_seen_warp kbt.settings = #fake_warp kbt.settings
