# Breaking netherrack by hand takes 40 ticks, or 28 with an early stop packet.
execute unless score @s kbt.run matches 1 run scoreboard players set #buried_refill kbt.settings 1
execute unless score #buried_grace kbt.settings matches 1.. run scoreboard players set #buried_refill kbt.settings 1
execute unless score #buried_refill kbt.settings matches 1 if predicate kbt:buried_fast_dig run scoreboard players set #buried_refill kbt.settings 1
