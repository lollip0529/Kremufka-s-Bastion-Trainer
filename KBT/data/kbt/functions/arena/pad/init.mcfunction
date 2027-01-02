scoreboard objectives add kbt.parked dummy
scoreboard objectives add kbt.lavapark dummy
execute unless score #arena_pad kbt.settings matches 1..2 run scoreboard players set #arena_pad kbt.settings 0
execute if score #arena_pad kbt.settings matches 1 unless score #pad_owned kbt.settings matches 1 run scoreboard players set #arena_pad kbt.settings 0
execute if score #arena_pad kbt.settings matches 2 unless score #lava_owned kbt.settings matches 1 run scoreboard players set #arena_pad kbt.settings 0
execute if score #pad_owned kbt.settings matches 1 in minecraft:the_nether run forceload add 1960 936 2087 1063
execute unless score #pad_owned kbt.settings matches 1 if data storage kbt:buried {prefilled:1b} in minecraft:the_nether run function kbt:arena/pad/reserve
scoreboard players set #pad_blocked kbt.settings 0
execute if score #lava_owned kbt.settings matches 1 in minecraft:the_nether run forceload add 1448 936 1575 1063
execute unless score #lava_owned kbt.settings matches 1 if data storage kbt:lava {prefilled:1b} in minecraft:the_nether run function kbt:arena/pad/lava/reserve
scoreboard players set #lava_blocked kbt.settings 0
function kbt:arena/pad/invalidate_lava
function kbt:arena/pad/invalidate_buried
execute if score #pad_owned kbt.settings matches 1 unless score #arena_pad kbt.settings matches 1 run scoreboard players set #arena_built_floor kbt.parked 2
execute if score #pad_owned kbt.settings matches 1 if score #arena_pad kbt.settings matches 1 run scoreboard players set #arena_built_floor kbt.settings 2
execute if score #lava_owned kbt.settings matches 1 unless score #arena_pad kbt.settings matches 2 run scoreboard players set #arena_built_floor kbt.lavapark 1
execute if score #lava_owned kbt.settings matches 1 if score #arena_pad kbt.settings matches 2 run scoreboard players set #arena_built_floor kbt.settings 1
