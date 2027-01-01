data modify storage kbt:savestate patch set value {NoAI:0b,NoGravity:0b,Invulnerable:0b}
execute if data storage kbt:savestate entity.nbt.NoGravity run data modify storage kbt:savestate patch.NoGravity set from storage kbt:savestate entity.nbt.NoGravity
execute if data storage kbt:savestate entity.nbt.Invulnerable run data modify storage kbt:savestate patch.Invulnerable set from storage kbt:savestate entity.nbt.Invulnerable
execute if score #ss_action kbt.settings matches 0 if data storage kbt:savestate entity.nbt.NoAI run data modify storage kbt:savestate patch.NoAI set from storage kbt:savestate entity.nbt.NoAI
execute unless score #ss_action kbt.settings matches 0 if data storage kbt:savestate entity.nbt.Motion run data modify storage kbt:savestate patch.Motion set from storage kbt:savestate entity.nbt.Motion
data modify storage kbt:savestate patch.Tags set from storage kbt:savestate entity.nbt.Tags
data modify entity @s {} merge from storage kbt:savestate patch
