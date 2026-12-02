scoreboard players operation #ss_slot kbt.settings = @s kbt.ss_rename
function kbt:savestate/library/lookup
data remove storage kbt:savestate_library name
scoreboard players set #ss_name_length kbt.settings 0
execute if entity @s[nbt={SelectedItem:{id:"minecraft:writable_book",tag:{kbtSavestateName:1b}}}] run data modify storage kbt:savestate_library name set from entity @s SelectedItem.tag.pages[0]
execute if entity @s[nbt={SelectedItem:{id:"minecraft:written_book",tag:{kbtSavestateName:1b}}}] run data modify storage kbt:savestate_library name set from entity @s SelectedItem.tag.title
execute if data storage kbt:savestate_library name store result score #ss_name_length kbt.settings run data get storage kbt:savestate_library name
execute unless score #ss_name_length kbt.settings matches 1..64 run tellraw @s {"text":"Hold the name book with 1 to 64 characters on page 1.","color":"yellow"}
execute unless data storage kbt:savestate_library record.slot run function kbt:savestate/library/rename_clear
execute if data storage kbt:savestate_library record.slot if score #ss_name_length kbt.settings matches 1..64 run function kbt:savestate/library/rename_commit
data remove storage kbt:savestate_library name
