scoreboard players set #placed_pad kbt.settings 0
execute unless entity @s[advancements={kbt:debug/ignited_block={pad_fire=false,pad_soul_fire=false}}] run scoreboard players set #placed_pad kbt.settings 1
execute unless entity @s[advancements={kbt:debug/ignited_block={lava_fire=false,lava_soul_fire=false}}] run scoreboard players set #placed_pad kbt.settings 2
advancement revoke @s only kbt:debug/ignited_block
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings if entity @s[gamemode=survival,scores={kbt.run=1..2,kbt.hp=1..}] run scoreboard players remove @s kbt.blocks 1
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run scoreboard players set #arena_fire_dirty kbt.settings 1
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run scoreboard players set #west_watch kbt.settings 0
