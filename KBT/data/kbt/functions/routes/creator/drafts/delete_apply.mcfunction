execute if data storage kbt:routes editor.pending{slot:0} run data remove storage kbt:routes draft
execute if data storage kbt:routes editor.pending{slot:0} run data remove storage kbt:routes editor.history
execute if data storage kbt:routes editor.pending{slot:0} run data remove storage kbt:routes editor.redo
execute if data storage kbt:routes editor.pending{slot:1} run data remove storage kbt:routes editor.backup_draft
tellraw @s {"text":"Draft deleted Saved routes, trials and PBs were kept","color":"green"}
scoreboard players set #led_dirty kbt.settings 1
function kbt:routes/creator/drafts/list
