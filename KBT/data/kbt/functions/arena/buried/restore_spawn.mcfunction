scoreboard players set #buried_grace kbt.settings 0
execute unless score #arena_pad kbt.settings matches 1..2 if data storage kbt:buried home[0] run function kbt:arena/buried/close_spawns
execute if score #arena_pad kbt.settings matches 1 if data storage kbt:buried pad[0] run function kbt:arena/buried/close_spawns
execute if score #arena_pad kbt.settings matches 2 if data storage kbt:buried lava[0] run function kbt:arena/buried/close_spawns
