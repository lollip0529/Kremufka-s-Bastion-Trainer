data modify storage kbt:savestate patch set value {Motion:[0.0d,0.0d,0.0d],NoAI:1b,NoGravity:1b,Invulnerable:1b}
execute if score #ss_local_pos kbt.settings matches 1 run data modify storage kbt:savestate patch.Pos set from storage kbt:savestate entity.nbt.Pos
execute if data storage kbt:savestate entity.nbt.Age run data modify storage kbt:savestate patch.Age set from storage kbt:savestate entity.nbt.Age
