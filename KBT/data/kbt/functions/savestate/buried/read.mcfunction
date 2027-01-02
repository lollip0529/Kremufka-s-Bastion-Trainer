# If the physical archive changed, capture it as a full legacy slot.
function kbt:savestate/buried/check
execute unless score #ss_rock kbt.settings matches 1 run data remove storage kbt:savestate_library pending.compact_buried
