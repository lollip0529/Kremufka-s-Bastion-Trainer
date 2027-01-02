execute unless data storage kbt:routes meta.legacy_movement_18 if data storage kbt:routes records[{id:18}] run data modify storage kbt:routes records[{id:18}].mode set value "movement"
execute unless data storage kbt:routes meta.legacy_movement_18 if data storage kbt:routes records[{id:18}] unless data storage kbt:routes records[{id:18,promoted:1b}] run data modify storage kbt:routes records[{id:18}].source set value 1
execute unless data storage kbt:routes meta.legacy_movement_18 if data storage kbt:routes draft{id:18} run data modify storage kbt:routes draft.mode set value "movement"
execute unless data storage kbt:routes meta.legacy_movement_18 if data storage kbt:routes draft{id:18} run data modify storage kbt:routes draft.source set value 1
data modify storage kbt:routes meta.legacy_movement_18 set value 1b
