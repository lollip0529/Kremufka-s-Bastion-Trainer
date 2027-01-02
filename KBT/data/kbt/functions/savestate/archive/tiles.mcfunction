execute if data storage kbt:savestate_library pending{full:0b} run function kbt:savestate/tiles/fast_a
execute if data storage kbt:savestate_library pending{full:1b,compact_buried:1b} if score #ss_tile_load kbt.settings matches 0 align xyz run function kbt:savestate/buried/read
execute if data storage kbt:savestate_library pending{full:1b,compact_buried:1b} align xyz run function kbt:savestate/buried/transfer
execute unless data storage kbt:savestate_library pending{full:0b} unless data storage kbt:savestate_library pending{full:1b,compact_buried:1b} run function kbt:savestate/tiles/a
