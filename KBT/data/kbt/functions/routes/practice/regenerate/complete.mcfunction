data remove storage kbt:route_practice regeneration
tag @s remove kbt.rp_regen
function kbt:routes/practice/mobs/restore
execute if data storage kbt:route_practice route.setup{ramparts_schema:1} run function kbt:routes/practice/ramparts/apply
execute unless data storage kbt:route_practice route{mode:"movement"} in minecraft:the_nether run function kbt:routes/practice/loot/prepare

scoreboard players set #rw_resume kbt.settings 2
function kbt:routes/practice/fake_warp/prepare
