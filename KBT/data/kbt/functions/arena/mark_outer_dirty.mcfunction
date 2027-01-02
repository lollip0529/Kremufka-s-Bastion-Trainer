scoreboard players set #placed_pad kbt.settings 0
execute unless entity @s[advancements={kbt:debug/dirty_outer={pad_west=false,pad_east=false,pad_north=false,pad_south=false}}] run scoreboard players set #placed_pad kbt.settings 1
execute unless entity @s[advancements={kbt:debug/dirty_outer={lava_west=false,lava_east=false,lava_north=false,lava_south=false}}] run scoreboard players set #placed_pad kbt.settings 2
advancement revoke @s only kbt:debug/dirty_outer
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run scoreboard players set #arena_outer_dirty kbt.settings 1
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run scoreboard players set #arena_buried_dirty kbt.settings 1
