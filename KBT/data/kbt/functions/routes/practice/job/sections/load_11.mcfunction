scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~0 ~48 ~31 ~15 ~63 952 128 984 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~16 ~1 ~48 minecraft:air if block 952 129 984 minecraft:air positioned 952 128 984 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~16 ~1 ~48 ~31 ~15 ~63 952 129 984 all store success score #rp_section_same kbt.settings run clone ~16 ~ ~48 ~31 ~1 ~63 952 128 984 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~0 ~48 ~31 ~15 ~63 952 128 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~16 ~48 ~31 ~31 ~63 952 144 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~16 ~48 ~31 ~31 ~63 952 144 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~32 ~48 ~31 ~47 ~63 952 160 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~32 ~48 ~31 ~47 ~63 952 160 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~48 ~48 ~31 ~63 ~63 952 176 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~48 ~48 ~31 ~63 ~63 952 176 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~64 ~48 ~31 ~79 ~63 952 192 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~64 ~48 ~31 ~79 ~63 952 192 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~80 ~48 ~31 ~95 ~63 952 208 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~80 ~48 ~31 ~95 ~63 952 208 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~96 ~48 ~31 ~111 ~63 952 224 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~96 ~48 ~31 ~111 ~63 952 224 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~16 ~112 ~48 ~31 ~127 ~63 952 240 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~16 ~112 ~48 ~31 ~127 ~63 952 240 984 replace force
