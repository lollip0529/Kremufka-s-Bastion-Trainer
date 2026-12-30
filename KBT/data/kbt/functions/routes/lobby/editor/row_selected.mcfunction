data modify storage kbt:lobby_editor entry.bullet set value '{"text":"> ","color":"dark_aqua","bold":true}'
data modify storage kbt:lobby_editor entry.selected set value 1b
data modify storage kbt:lobby_editor selected set from storage kbt:lobby_editor record
data modify storage kbt:lobby_editor view set from storage kbt:lobby_editor entry
