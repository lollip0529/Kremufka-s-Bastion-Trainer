data modify storage kbt:savestate patch set value {Motion:[0.0d,0.0d,0.0d],NoAI:1b,NoGravity:1b,Invulnerable:1b}
data modify storage kbt:savestate patch.Pos set from storage kbt:savestate entity.nbt.Pos
execute unless score #arena_pad kbt.settings matches 1 if data storage kbt:savestate current{pad:1b} run data remove storage kbt:savestate patch.Pos
execute if data storage kbt:savestate entity.nbt.Age run data modify storage kbt:savestate patch.Age set from storage kbt:savestate entity.nbt.Age
