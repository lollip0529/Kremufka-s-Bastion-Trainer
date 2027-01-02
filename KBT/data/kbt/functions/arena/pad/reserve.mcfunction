execute unless data storage kbt:pad buried positioned 1960 128 936 run function kbt:arena/pad/tickets/capture
execute store success score #pad_added kbt.settings run forceload add 1960 936 2087 1063
execute if score #pad_added kbt.settings matches 1 unless data storage kbt:pad buried run data modify storage kbt:pad buried set from storage kbt:pad mask
data remove storage kbt:pad mask
