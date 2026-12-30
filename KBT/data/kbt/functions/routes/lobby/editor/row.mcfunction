data modify storage kbt:lobby_editor record set from storage kbt:lobby_editor list[0]
data modify storage kbt:lobby_editor entry set value {id:0,slot:-1,name:"",type:"Bridge",difficulty:"--",state:"Layout ready",icon:"minecraft:polished_blackstone_bricks",bullet:'{"text":"- ","color":"dark_gray"}'}
data modify storage kbt:lobby_editor entry.id set from storage kbt:lobby_editor record.id
data modify storage kbt:lobby_editor entry.name set from storage kbt:lobby_editor record.name
execute if data storage kbt:lobby_editor slots[0] run data modify storage kbt:lobby_editor entry.slot set from storage kbt:lobby_editor slots[0]
execute if data storage kbt:lobby_editor record{bastion:1} run data modify storage kbt:lobby_editor entry.type set value "Treasure"
execute if data storage kbt:lobby_editor record{bastion:2} run data modify storage kbt:lobby_editor entry.type set value "Housing"
execute if data storage kbt:lobby_editor record{bastion:3} run data modify storage kbt:lobby_editor entry.type set value "Stables"
execute if data storage kbt:lobby_editor record{difficulty:1} run data modify storage kbt:lobby_editor entry.difficulty set value "Beginner"
execute if data storage kbt:lobby_editor record{difficulty:1} run data modify storage kbt:lobby_editor entry.icon set value "minecraft:emerald"
execute if data storage kbt:lobby_editor record{difficulty:1} run data modify storage kbt:lobby_editor entry.bullet set value '{"text":"- ","color":"dark_green"}'
execute if data storage kbt:lobby_editor record{difficulty:2} run data modify storage kbt:lobby_editor entry.difficulty set value "Intermediate"
execute if data storage kbt:lobby_editor record{difficulty:2} run data modify storage kbt:lobby_editor entry.icon set value "minecraft:gold_ingot"
execute if data storage kbt:lobby_editor record{difficulty:2} run data modify storage kbt:lobby_editor entry.bullet set value '{"text":"- ","color":"gold"}'
execute if data storage kbt:lobby_editor record{difficulty:3} run data modify storage kbt:lobby_editor entry.difficulty set value "Advanced"
execute if data storage kbt:lobby_editor record{difficulty:3} run data modify storage kbt:lobby_editor entry.icon set value "minecraft:redstone"
execute if data storage kbt:lobby_editor record{difficulty:3} run data modify storage kbt:lobby_editor entry.bullet set value '{"text":"- ","color":"dark_red"}'
execute unless data storage kbt:lobby_editor record.import_key unless data storage kbt:lobby_editor record.layout{mode:"snapshot",schema:1} run data modify storage kbt:lobby_editor entry.state set value "Layout not prepared"
execute if data storage kbt:lobby_editor record.import_key run data modify storage kbt:lobby_editor entry.state set value "Read-only import"
execute if data storage kbt:lobby_editor entry{slot:0} run data modify storage kbt:lobby_editor entry.state set value "Current draft"
execute if data storage kbt:lobby_editor entry{slot:1} run data modify storage kbt:lobby_editor entry.state set value "Backup draft"
execute store result score #led_id kbt.settings run data get storage kbt:lobby_editor entry.id
execute store result score #led_slot kbt.settings run data get storage kbt:lobby_editor entry.slot
execute if score #led_id kbt.settings = #led_sel_id kbt.settings if score #led_slot kbt.settings = #led_sel_slot kbt.settings run function kbt:routes/lobby/editor/row_selected
data modify storage kbt:lobby_editor choices append from storage kbt:lobby_editor entry
data remove storage kbt:lobby_editor list[0]
data remove storage kbt:lobby_editor slots[0]
execute if data storage kbt:lobby_editor list[0] run function kbt:routes/lobby/editor/row
