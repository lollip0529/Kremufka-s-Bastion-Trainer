# Prove the first tile above the Nether roof is uniform, then compare every tile against it.
scoreboard players set #pad_ok kbt.settings 0
scoreboard players set #pad_prefilled kbt.settings 0
execute if data storage kbt:buried {prefilled:1b} if block 1960 129 936 minecraft:netherrack run scoreboard players set #pad_prefilled kbt.settings 1
execute if score #pad_prefilled kbt.settings matches 1 run scoreboard players add #pad_ok kbt.settings 1
execute if block 1960 129 936 minecraft:air run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1974 129 936 1961 129 936 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 129 950 1960 129 937 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 254 951 1960 130 936 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1960 129 952 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1960 129 968 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1960 129 984 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1960 129 1000 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1960 129 1016 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1960 129 1032 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1960 129 1048 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1976 129 936 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1976 129 952 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1976 129 968 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1976 129 984 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1976 129 1000 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1976 129 1016 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1976 129 1032 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1976 129 1048 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1992 129 936 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1992 129 952 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1992 129 968 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1992 129 984 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1992 129 1000 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1992 129 1016 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1992 129 1032 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 1992 129 1048 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2008 129 936 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2008 129 952 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2008 129 968 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2008 129 984 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2008 129 1000 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2008 129 1016 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2008 129 1032 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2008 129 1048 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2024 129 936 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2024 129 952 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2024 129 968 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2024 129 984 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2024 129 1000 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2024 129 1016 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2024 129 1032 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2024 129 1048 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2040 129 936 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2040 129 952 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2040 129 968 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2040 129 984 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2040 129 1000 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2040 129 1016 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2040 129 1032 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2040 129 1048 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2056 129 936 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2056 129 952 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2056 129 968 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2056 129 984 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2056 129 1000 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2056 129 1016 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2056 129 1032 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2056 129 1048 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2072 129 936 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2072 129 952 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2072 129 968 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2072 129 984 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2072 129 1000 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2072 129 1016 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2072 129 1032 all run scoreboard players add #pad_ok kbt.settings 1
execute if blocks 1960 129 936 1975 255 951 2072 129 1048 all run scoreboard players add #pad_ok kbt.settings 1
execute if score #pad_ok kbt.settings matches 67 if score #pad_prefilled kbt.settings matches 0 run function kbt:arena/pad/check_roof
execute if score #pad_prefilled kbt.settings matches 1 unless blocks 1960 128 936 2087 128 1063 1960 129 936 all run scoreboard players set #pad_ok kbt.settings 0
execute if score #pad_ok kbt.settings matches 67 unless entity @e[x=1960,y=128,z=936,dx=127,dy=127,dz=127] run scoreboard players set #pad_owned kbt.settings 1
execute if score #pad_owned kbt.settings matches 1 if score #pad_prefilled kbt.settings matches 1 run function kbt:arena/pad/prefilled
execute unless score #pad_owned kbt.settings matches 1 if score #pad_tickets kbt.settings matches 81 run forceload remove 1960 936 2087 1063
execute unless score #pad_owned kbt.settings matches 1 run scoreboard players set #pad_wanted kbt.settings 0
execute unless score #pad_owned kbt.settings matches 1 run scoreboard players set #pad_blocked kbt.settings 1
execute unless score #pad_owned kbt.settings matches 1 run tellraw @a[tag=kbt.start_player] {"text":"The second arena is occupied. Using the original arena for buried practice.","color":"yellow"}
