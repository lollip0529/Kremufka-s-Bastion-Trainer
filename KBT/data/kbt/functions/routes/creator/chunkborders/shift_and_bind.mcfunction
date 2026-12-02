function kbt:routes/builtin/check_chunks
execute unless score #bi_loaded kbt.settings matches 1 run tellraw @s {"text":"Wait for the arena chunks to load, then click Fix Chunkborders again.","color":"yellow"}
execute if score #bi_loaded kbt.settings matches 1 run function kbt:routes/creator/chunkborders/shift_loaded
