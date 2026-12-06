execute if score #mpl_import kbt.settings matches 1 run tellraw @s {"text":"A playlist import is already in progress","color":"yellow"}
execute unless score #mpl_import kbt.settings matches 1 run function kbt:movement/playlists/import/check
