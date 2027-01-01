function kbt:arena/buried/read_pos
scoreboard players set #buried_grace kbt.settings 20
scoreboard players set #buried_carved kbt.settings 0
execute if block ~ ~ ~ minecraft:netherrack run scoreboard players set #buried_carved kbt.settings 1
execute if block ~ ~1 ~ minecraft:netherrack run scoreboard players set #buried_carved kbt.settings 1
execute if score #buried_carved kbt.settings matches 1 if score #buried_x kbt.settings matches 936..1063 if score #buried_y kbt.settings matches 128..254 if score #buried_z kbt.settings matches 936..1063 align xyz run function kbt:arena/buried/carve_spawn
