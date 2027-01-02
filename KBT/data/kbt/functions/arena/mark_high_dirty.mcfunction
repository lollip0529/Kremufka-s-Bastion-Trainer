scoreboard players set #placed_pad kbt.settings 0
execute if entity @s[advancements={kbt:debug/dirty_high={pad_placed=true}}] run scoreboard players set #placed_pad kbt.settings 1
execute if entity @s[advancements={kbt:debug/dirty_high={lava_placed=true}}] run scoreboard players set #placed_pad kbt.settings 2
advancement revoke @s only kbt:debug/dirty_high
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run scoreboard players set #arena_high_dirty kbt.settings 1
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run scoreboard players set #arena_buried_dirty kbt.settings 1
