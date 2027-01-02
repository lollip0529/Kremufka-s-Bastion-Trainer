scoreboard players set #gp_slice kbt.settings 0
scoreboard players set #gp_generation kbt.settings 0
scoreboard players set #gp_piglins_off kbt.settings 0
# State 5 holds the player in spectator until the second placement pass.
scoreboard players set #gp_loading kbt.settings 5
scoreboard players operation #gp_next_rng kbt.settings = current bastion.rng
function kbt:practice/loading/defer
schedule function kbt:practice/loading/continue 1t replace
