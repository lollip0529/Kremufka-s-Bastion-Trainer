# Keep the source pad fixed while the snapshot is written across ticks.
execute if score #arena_pad kbt.settings matches 1..2 run scoreboard players operation #rp_save_pad kbt.settings = #arena_pad kbt.settings
execute if score #rp_save_pad kbt.settings matches 0 run function kbt:routes/practice/mobs/capture
execute if score #rp_save_pad kbt.settings matches 0 unless score #rp_items_captured kbt.settings matches 1 run function kbt:routes/practice/items/capture
execute if score #rp_save_pad kbt.settings matches 1 positioned 1960 128 936 align xyz run function kbt:routes/practice/job/capture_pad
execute if score #rp_save_pad kbt.settings matches 2 positioned 1448 128 936 align xyz run function kbt:routes/practice/job/capture_pad
execute if score #rp_save_pad kbt.settings matches 1..2 run data remove storage kbt:route_practice candidate.mobs
execute if data storage kbt:route_mobs captured[0] run data modify storage kbt:route_practice candidate.mobs set from storage kbt:route_mobs captured
execute unless score #rp_items_captured kbt.settings matches 1 run data remove storage kbt:route_practice candidate.start_items
execute unless score #rp_items_captured kbt.settings matches 1 if data storage kbt:route_items captured[0] run data modify storage kbt:route_practice candidate.start_items set from storage kbt:route_items captured
