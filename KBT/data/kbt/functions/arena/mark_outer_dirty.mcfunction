scoreboard players set #placed_pad kbt.settings 0
execute if entity @s[advancements={kbt:debug/dirty_outer={west=false,east=false,north=false,south=false}}] run scoreboard players set #placed_pad kbt.settings 1
advancement revoke @s only kbt:debug/dirty_outer
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run scoreboard players set #arena_outer_dirty kbt.settings 1
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run scoreboard players set #arena_buried_dirty kbt.settings 1
