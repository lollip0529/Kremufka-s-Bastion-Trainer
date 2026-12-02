function kbt:savestate/library/rename_clear
scoreboard players operation @s kbt.ss_rename = #ss_slot kbt.settings
give @s minecraft:writable_book{kbtSavestateName:1b,display:{Name:'{"text":"Savestate Name","color":"aqua","italic":false}'}} 1
tellraw @s [{"text":"Rename ","color":"aqua"},{"nbt":"record.name","storage":"kbt:savestate_library","color":"gold"},{"text":". Enter the name on page 1, click Done, then hold the book and click Apply Name.","color":"gray"}]
function kbt:savestate/library/rename_controls
