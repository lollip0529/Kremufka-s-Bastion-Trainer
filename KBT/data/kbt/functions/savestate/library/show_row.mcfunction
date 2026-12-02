function kbt:savestate/library/definition
data modify storage kbt:savestate_library row_label set from storage kbt:savestate_library definition.normal
execute if score @s kbt.ss_select = #ss_slot kbt.settings run data modify storage kbt:savestate_library row_label set from storage kbt:savestate_library definition.selected
data modify storage kbt:savestate_library row_mode set value "General Prac."
execute if data storage kbt:savestate_library record{mode:1} run data modify storage kbt:savestate_library row_mode set value "Route Prac."
tellraw @s [{"nbt":"row_label","storage":"kbt:savestate_library","interpret":true},{"text":"  ","color":"gray"},{"nbt":"row_mode","storage":"kbt:savestate_library","color":"gray"},{"text":"  "},{"nbt":"definition.rename","storage":"kbt:savestate_library","interpret":true},{"text":" "},{"nbt":"definition.delete","storage":"kbt:savestate_library","interpret":true}]
