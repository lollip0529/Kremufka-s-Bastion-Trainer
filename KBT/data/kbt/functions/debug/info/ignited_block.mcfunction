scoreboard players set #placed_pad kbt.settings 0
execute if entity @s[advancements={kbt:debug/ignited_block={fire=false,soul_fire=false}}] run scoreboard players set #placed_pad kbt.settings 1
advancement revoke @s only kbt:debug/ignited_block
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings if entity @s[gamemode=survival,scores={kbt.run=1..2,kbt.hp=1..}] run scoreboard players remove @s kbt.blocks 1
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run scoreboard players set #arena_fire_dirty kbt.settings 1
