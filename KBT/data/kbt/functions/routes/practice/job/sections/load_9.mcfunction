scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~0 ~16 ~31 ~15 ~31 952 128 952 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~16 ~1 ~16 minecraft:air if block 952 129 952 minecraft:air positioned 952 128 952 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~16 ~1 ~16 ~31 ~15 ~31 952 129 952 all store success score #rp_section_same kbt.settings run clone ~16 ~ ~16 ~31 ~1 ~31 952 128 952 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~0 ~16 ~31 ~15 ~31 952 128 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~16 ~16 ~31 ~31 ~31 952 144 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~16 ~16 ~31 ~31 ~31 952 144 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~32 ~16 ~31 ~47 ~31 952 160 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~32 ~16 ~31 ~47 ~31 952 160 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~48 ~16 ~31 ~63 ~31 952 176 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~48 ~16 ~31 ~63 ~31 952 176 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~64 ~16 ~31 ~79 ~31 952 192 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~64 ~16 ~31 ~79 ~31 952 192 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~80 ~16 ~31 ~95 ~31 952 208 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~80 ~16 ~31 ~95 ~31 952 208 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~96 ~16 ~31 ~111 ~31 952 224 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~96 ~16 ~31 ~111 ~31 952 224 952 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~112 ~16 ~31 ~127 ~31 952 240 952 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~112 ~16 ~31 ~127 ~31 952 240 952 replace force
