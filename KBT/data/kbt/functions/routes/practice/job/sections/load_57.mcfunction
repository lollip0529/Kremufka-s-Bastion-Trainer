scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~0 ~16 ~127 ~15 ~31 1048 128 952 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~112 ~1 ~16 minecraft:air if block 1048 129 952 minecraft:air positioned 1048 128 952 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~112 ~1 ~16 ~127 ~15 ~31 1048 129 952 all store success score #rp_section_same kbt.settings run clone ~112 ~ ~16 ~127 ~1 ~31 1048 128 952 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~0 ~16 ~127 ~15 ~31 1048 128 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~16 ~16 ~127 ~31 ~31 1048 144 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~16 ~16 ~127 ~31 ~31 1048 144 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~32 ~16 ~127 ~47 ~31 1048 160 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~32 ~16 ~127 ~47 ~31 1048 160 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~48 ~16 ~127 ~63 ~31 1048 176 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~48 ~16 ~127 ~63 ~31 1048 176 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~64 ~16 ~127 ~79 ~31 1048 192 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~64 ~16 ~127 ~79 ~31 1048 192 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~80 ~16 ~127 ~95 ~31 1048 208 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~80 ~16 ~127 ~95 ~31 1048 208 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~96 ~16 ~127 ~111 ~31 1048 224 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~96 ~16 ~127 ~111 ~31 1048 224 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~112 ~112 ~16 ~127 ~127 ~31 1048 240 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~112 ~112 ~16 ~127 ~127 ~31 1048 240 952 replace force
