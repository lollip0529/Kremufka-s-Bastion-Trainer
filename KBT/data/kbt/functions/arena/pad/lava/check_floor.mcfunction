# Only accept a continuous rim and a full sheet of source blocks.
execute unless blocks 1448 128 936 1574 128 936 1449 128 936 all run scoreboard players set #pad_ok kbt.settings 0
execute unless blocks 1448 128 936 1575 128 936 1448 128 1063 all run scoreboard players set #pad_ok kbt.settings 0
execute unless blocks 1448 128 936 1448 128 1062 1448 128 937 all run scoreboard players set #pad_ok kbt.settings 0
execute unless blocks 1448 128 936 1448 128 1063 1575 128 936 all run scoreboard players set #pad_ok kbt.settings 0
execute unless block 1449 128 937 minecraft:lava[level=0] run scoreboard players set #pad_ok kbt.settings 0
execute unless blocks 1449 128 937 1573 128 937 1450 128 937 all run scoreboard players set #pad_ok kbt.settings 0
execute unless blocks 1449 128 937 1574 128 1061 1449 128 938 all run scoreboard players set #pad_ok kbt.settings 0
