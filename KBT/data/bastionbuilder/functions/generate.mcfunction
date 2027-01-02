# Slice 1 opens the build and slice 2 finishes it. Direct calls do both in one tick.
execute unless score #gp_slice kbt.settings matches 2 run function bastionbuilder:internal/pre_place
execute if score #gp_slice kbt.settings matches 2 run gamerule doMobLoot false
execute if score #gp_slice kbt.settings matches 2 run gamerule doTileDrops false

execute if score bastion_type bastion.temp matches 1 align xyz positioned ~0.5 ~ ~0.5 run function bastionbuilder:internal/bridge
execute if score bastion_type bastion.temp matches 2 align xyz positioned ~0.5 ~ ~0.5 run function bastionbuilder:internal/hoglin_stable
execute if score bastion_type bastion.temp matches 3 align xyz positioned ~0.5 ~ ~0.5 run function bastionbuilder:internal/treasure
execute if score bastion_type bastion.temp matches 4 align xyz positioned ~0.5 ~ ~0.5 run function bastionbuilder:internal/units

execute unless score #gp_slice kbt.settings matches 1 run function bastionbuilder:internal/post_place
# Restore the drop rules saved by the terrain reset before yielding.
execute if score #gp_slice kbt.settings matches 1 run function kbt:arena/mutation/restore
