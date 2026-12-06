function kbt:routes/practice/restart
execute unless score #rp_job kbt.settings matches 2 run function kbt:routes/practice/return_lobby
