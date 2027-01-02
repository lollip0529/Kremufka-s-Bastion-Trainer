scoreboard players set #pad_ok kbt.settings 1
function kbt:arena/pad/check_body
execute if data storage kbt:lava {prefilled:1b} if block 1448 128 936 minecraft:netherrack run scoreboard players set #lava_prefilled kbt.settings 1
execute if score #pad_ok kbt.settings matches 67 if score #lava_prefilled kbt.settings matches 1 run function kbt:arena/pad/lava/check_floor
execute if score #pad_ok kbt.settings matches 67 if score #lava_prefilled kbt.settings matches 0 run function kbt:arena/pad/check_roof
