execute unless score #blaze kbt.settings matches 0..5 run scoreboard players set #blaze kbt.settings 0
execute unless score #arena_pad kbt.settings matches 1..2 unless score #blaze kbt.settings matches 1 positioned 1000 176 1000 run function kbt:fortpie/choose
execute if score #arena_pad kbt.settings matches 1 unless score #blaze kbt.settings matches 1 positioned 2024 176 1000 run function kbt:fortpie/choose
execute if score #arena_pad kbt.settings matches 2 unless score #blaze kbt.settings matches 1 positioned 1512 176 1000 run function kbt:fortpie/choose
