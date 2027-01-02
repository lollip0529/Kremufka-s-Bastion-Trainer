scoreboard players set #pad_ok kbt.settings 0
scoreboard players set #pad_prefilled kbt.settings 0
execute if data storage kbt:buried {prefilled:1b} if block 1960 129 936 minecraft:netherrack run scoreboard players set #pad_prefilled kbt.settings 1
execute if score #pad_prefilled kbt.settings matches 1 run scoreboard players add #pad_ok kbt.settings 1
execute if block 1960 129 936 minecraft:air run scoreboard players add #pad_ok kbt.settings 1
execute if score #pad_ok kbt.settings matches 1 positioned 1960 129 936 run function kbt:arena/pad/check_body
execute if score #pad_ok kbt.settings matches 67 if score #pad_prefilled kbt.settings matches 0 positioned 1960 128 936 run function kbt:arena/pad/check_roof
execute if score #pad_prefilled kbt.settings matches 1 unless blocks 1960 128 936 2087 128 1063 1960 129 936 all run scoreboard players set #pad_ok kbt.settings 0
execute if score #pad_ok kbt.settings matches 67 unless entity @e[x=1960,y=128,z=936,dx=127,dy=127,dz=127] run scoreboard players set #pad_owned kbt.settings 1
execute if score #pad_owned kbt.settings matches 1 if score #pad_prefilled kbt.settings matches 1 run function kbt:arena/pad/prefilled
execute unless score #pad_owned kbt.settings matches 1 if data storage kbt:pad buried run data modify storage kbt:pad mask set from storage kbt:pad buried
execute unless score #pad_owned kbt.settings matches 1 if data storage kbt:pad buried positioned 1960 128 936 run function kbt:arena/pad/tickets/release
data remove storage kbt:pad buried
execute unless score #pad_owned kbt.settings matches 1 run scoreboard players set #pad_wanted kbt.settings 0
execute unless score #pad_owned kbt.settings matches 1 run scoreboard players set #pad_blocked kbt.settings 1
execute unless score #pad_owned kbt.settings matches 1 run tellraw @a[tag=kbt.start_player] {"text":"The second arena is occupied. Using the original arena for buried practice.","color":"yellow"}
