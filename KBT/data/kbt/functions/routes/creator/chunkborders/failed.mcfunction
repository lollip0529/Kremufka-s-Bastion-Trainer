data remove storage kbt:route_practice chunkborders_pending
data remove storage kbt:share arena
function kbt:arena/invalidate
scoreboard players set #arena_ready kbt.settings 0
tellraw @s {"text":"Fix Chunkborders could not save the layout. Reopen the saved route or trial before trying again.","color":"red"}
