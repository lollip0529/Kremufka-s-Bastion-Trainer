scoreboard players set #pad_wanted kbt.settings 0
execute if score #arena_pad kbt.settings matches 1..2 in minecraft:the_nether run function kbt:arena/pad/swap
