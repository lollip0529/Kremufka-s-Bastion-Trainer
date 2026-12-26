advancement revoke @s only kbt:debug/placed_block
scoreboard players set #arena_built_type kbt.settings -2
scoreboard players set #arena_buried_dirty kbt.settings 1
scoreboard players set #arena_fire_dirty kbt.settings 1
scoreboard players set #arena_floor_dirty kbt.settings 1
scoreboard players set #arena_blocks_dirty kbt.settings 1
execute if entity @s[gamemode=survival,scores={kbt.run=1..2,kbt.hp=1..}] run scoreboard players add @s kbt.blocks 1
execute if score #mv_playlist kbt.settings matches 1 if score #rp_active kbt.settings matches 1 if score #rt_state kbt.settings matches 1 if entity @s[tag=kbt.rp_runner,tag=kbt.mv_playlist,gamemode=survival,scores={kbt.run=1,kbt.hp=1..}] run function kbt:practice/on_first_move
