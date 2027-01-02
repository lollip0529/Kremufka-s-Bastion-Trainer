scoreboard players set #placed_pad kbt.settings 0
execute if entity @s[advancements={kbt:debug/dirty_floor={pad_placed=true}}] run scoreboard players set #placed_pad kbt.settings 1
execute if entity @s[advancements={kbt:debug/dirty_floor={lava_placed=true}}] run scoreboard players set #placed_pad kbt.settings 2
advancement revoke @s only kbt:debug/dirty_floor
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run scoreboard players set #arena_floor_dirty kbt.settings 1
