execute if score #arena_pad kbt.settings matches 1..2 run function kbt:arena/pad/home
function kbt:arena/mutation/begin
function kbt:fortpie/clear
function kbt:debug/info/reset
scoreboard players set #gold_ground kbt.settings 0
scoreboard players set #arena_ready kbt.settings 0
scoreboard players set #arena_migrate kbt.settings 0
kill @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,type=!minecraft:player]
function kbt:arena/mutation/end
function kbt:arena/invalidate
