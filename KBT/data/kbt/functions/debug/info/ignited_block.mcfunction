advancement revoke @s only kbt:debug/ignited_block
execute if entity @s[gamemode=survival,scores={kbt.run=1..2,kbt.hp=1..}] run scoreboard players remove @s kbt.blocks 1
scoreboard players set #arena_fire_dirty kbt.settings 1
