scoreboard players set #placed_pad kbt.settings 0
execute if entity @s[advancements={kbt:debug/placed_block={pad_placed=true}}] run scoreboard players set #placed_pad kbt.settings 1
execute if entity @s[advancements={kbt:debug/placed_block={lava_placed=true}}] run scoreboard players set #placed_pad kbt.settings 2
advancement revoke @s only kbt:debug/placed_block
execute if score #placed_pad kbt.settings matches 0 if score #arena_pad kbt.settings matches 1..2 run function kbt:arena/pad/invalidate_home
execute if score #placed_pad kbt.settings matches 1 if score #pad_owned kbt.settings matches 1 unless score #arena_pad kbt.settings matches 1 run function kbt:arena/pad/invalidate_buried
execute if score #placed_pad kbt.settings matches 2 if score #lava_owned kbt.settings matches 1 unless score #arena_pad kbt.settings matches 2 run function kbt:arena/pad/invalidate_lava
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run function kbt:arena/mark_placed
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings if entity @s[gamemode=survival,scores={kbt.run=1..2,kbt.hp=1..}] run scoreboard players add @s kbt.blocks 1
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings if score #mv_playlist kbt.settings matches 1 if score #rp_active kbt.settings matches 1 if score #rt_state kbt.settings matches 1 if entity @s[tag=kbt.rp_runner,tag=kbt.mv_playlist,gamemode=survival,scores={kbt.run=1,kbt.hp=1..}] run function kbt:practice/on_first_move
