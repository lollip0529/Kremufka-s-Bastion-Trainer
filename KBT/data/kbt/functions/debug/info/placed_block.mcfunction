scoreboard players set #placed_pad kbt.settings 0
execute if entity @s[advancements={kbt:debug/placed_block={pad_placed=true}}] run scoreboard players set #placed_pad kbt.settings 1
advancement revoke @s only kbt:debug/placed_block
execute if score #pad_owned kbt.settings matches 1 unless score #placed_pad kbt.settings = #arena_pad kbt.settings run function kbt:arena/pad/invalidate_parked
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings run function kbt:arena/mark_placed
execute if score #placed_pad kbt.settings = #arena_pad kbt.settings if entity @s[gamemode=survival,scores={kbt.run=1..2,kbt.hp=1..}] run scoreboard players add @s kbt.blocks 1
