execute if score #pad_releasing kbt.settings matches 0 run data modify storage kbt:pad mask append value 0b
execute if score #pad_releasing kbt.settings matches 0 store success storage kbt:pad mask[-1] byte 1 run forceload query ~ ~
execute if score #pad_releasing kbt.settings matches 1 store result score #pad_held kbt.settings run data get storage kbt:pad mask[0]
execute if score #pad_releasing kbt.settings matches 1 if score #pad_held kbt.settings matches 0 run forceload remove ~ ~
execute if score #pad_releasing kbt.settings matches 1 run data remove storage kbt:pad mask[0]
scoreboard players remove #pad_rows kbt.settings 1
execute if score #pad_rows kbt.settings matches 1.. positioned ~ ~ ~16 run function kbt:arena/pad/tickets/chunk
