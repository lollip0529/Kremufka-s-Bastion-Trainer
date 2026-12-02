execute if entity @s[tag=kbt.sj_browser] run function kbt:movement/specific/close
execute if entity @s[tag=kbt.mpl_browser] run function kbt:movement/playlists/ui/close
tag @s add kbt.mv_create
function kbt:routes/setup/open
tag @s remove kbt.mv_create
