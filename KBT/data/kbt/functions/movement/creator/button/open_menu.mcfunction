execute if entity @s[tag=kbt.sj_browser] run function kbt:movement/specific/close
execute if entity @s[tag=kbt.mpl_browser] run function kbt:movement/playlists/ui/close
function kbt:routes/lobby/buttons/open_menu
data modify storage kbt:route_setup creator_mode set value "movement"
