execute unless data storage kbt:pad lava positioned 1448 128 936 run function kbt:arena/pad/tickets/capture
execute store success score #pad_added kbt.settings run forceload add 1448 936 1575 1063
execute if score #pad_added kbt.settings matches 1 unless data storage kbt:pad lava run data modify storage kbt:pad lava set from storage kbt:pad mask
data remove storage kbt:pad mask
