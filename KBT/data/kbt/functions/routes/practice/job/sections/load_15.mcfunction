scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~0 ~112 ~31 ~15 ~127 952 128 1048 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~16 ~1 ~112 minecraft:air if block 952 129 1048 minecraft:air positioned 952 128 1048 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~16 ~1 ~112 ~31 ~15 ~127 952 129 1048 all store success score #rp_section_same kbt.settings run clone ~16 ~ ~112 ~31 ~1 ~127 952 128 1048 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~0 ~112 ~31 ~15 ~127 952 128 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~16 ~112 ~31 ~31 ~127 952 144 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~16 ~112 ~31 ~31 ~127 952 144 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~32 ~112 ~31 ~47 ~127 952 160 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~32 ~112 ~31 ~47 ~127 952 160 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~48 ~112 ~31 ~63 ~127 952 176 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~48 ~112 ~31 ~63 ~127 952 176 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~64 ~112 ~31 ~79 ~127 952 192 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~64 ~112 ~31 ~79 ~127 952 192 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~80 ~112 ~31 ~95 ~127 952 208 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~80 ~112 ~31 ~95 ~127 952 208 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~96 ~112 ~31 ~111 ~127 952 224 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~96 ~112 ~31 ~111 ~127 952 224 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~112 ~112 ~31 ~127 ~127 952 240 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~112 ~112 ~31 ~127 ~127 952 240 1048 replace force
