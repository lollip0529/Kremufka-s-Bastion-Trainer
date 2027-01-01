execute unless score #arena_pad kbt.settings matches 1 in minecraft:the_end run function kbt:routes/setup/check_chunks
execute if score #arena_pad kbt.settings matches 1 in minecraft:the_end run function kbt:arena/pad/check_chunks
scoreboard players operation #fw_ready kbt.settings = #rc_loaded kbt.settings
