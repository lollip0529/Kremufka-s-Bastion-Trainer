execute unless data storage kbt:routes editor.history run data modify storage kbt:routes editor.history set value []
data modify storage kbt:routes editor.history append from storage kbt:routes draft
execute if data storage kbt:routes editor.history[32] run data remove storage kbt:routes editor.history[0]
