scoreboard players set #pad_ok kbt.settings 0
scoreboard players set #lava_prefilled kbt.settings 0
execute if block 1448 129 936 minecraft:air positioned 1448 129 936 run function kbt:arena/pad/lava/check
execute if score #pad_ok kbt.settings matches 67 unless entity @e[x=1448,y=128,z=936,dx=127,dy=127,dz=127] run scoreboard players set #lava_owned kbt.settings 1
execute if score #lava_owned kbt.settings matches 1 run function kbt:arena/pad/lava/prepare
execute unless score #lava_owned kbt.settings matches 1 if data storage kbt:pad lava run data modify storage kbt:pad mask set from storage kbt:pad lava
execute unless score #lava_owned kbt.settings matches 1 if data storage kbt:pad lava positioned 1448 128 936 run function kbt:arena/pad/tickets/release
data remove storage kbt:pad lava
execute unless score #lava_owned kbt.settings matches 1 run scoreboard players set #pad_wanted kbt.settings 0
execute unless score #lava_owned kbt.settings matches 1 run scoreboard players set #lava_blocked kbt.settings 1
execute unless score #lava_owned kbt.settings matches 1 run tellraw @a[tag=kbt.start_player] {"text":"The lava arena is occupied. Using the original arena for lava practice.","color":"yellow"}
