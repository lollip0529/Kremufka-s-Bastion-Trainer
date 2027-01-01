scoreboard objectives add kbt.parked dummy
execute unless score #arena_pad kbt.settings matches 1 run scoreboard players set #arena_pad kbt.settings 0
execute unless score #pad_owned kbt.settings matches 1 run scoreboard players set #arena_pad kbt.settings 0
execute if score #pad_owned kbt.settings matches 1 in minecraft:the_nether run forceload add 1960 936 2087 1063
execute unless score #pad_owned kbt.settings matches 1 if data storage kbt:buried {prefilled:1b} in minecraft:the_nether store result score #pad_tickets kbt.settings run forceload add 1960 936 2087 1063
scoreboard players set #pad_blocked kbt.settings 0
function kbt:arena/pad/invalidate_parked
execute if score #pad_owned kbt.settings matches 1 unless score #arena_pad kbt.settings matches 1 run scoreboard players set #arena_built_floor kbt.parked 2
execute if score #pad_owned kbt.settings matches 1 if score #arena_pad kbt.settings matches 1 run scoreboard players set #arena_built_floor kbt.settings 2
