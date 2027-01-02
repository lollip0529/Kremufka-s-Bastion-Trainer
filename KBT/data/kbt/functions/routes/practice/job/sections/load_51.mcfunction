scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~0 ~48 ~111 ~15 ~63 1032 128 984 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~96 ~1 ~48 minecraft:air if block 1032 129 984 minecraft:air positioned 1032 128 984 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~96 ~1 ~48 ~111 ~15 ~63 1032 129 984 all store success score #rp_section_same kbt.settings run clone ~96 ~ ~48 ~111 ~1 ~63 1032 128 984 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~0 ~48 ~111 ~15 ~63 1032 128 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~16 ~48 ~111 ~31 ~63 1032 144 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~16 ~48 ~111 ~31 ~63 1032 144 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~32 ~48 ~111 ~47 ~63 1032 160 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~32 ~48 ~111 ~47 ~63 1032 160 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~48 ~48 ~111 ~63 ~63 1032 176 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~48 ~48 ~111 ~63 ~63 1032 176 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~64 ~48 ~111 ~79 ~63 1032 192 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~64 ~48 ~111 ~79 ~63 1032 192 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~80 ~48 ~111 ~95 ~63 1032 208 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~80 ~48 ~111 ~95 ~63 1032 208 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~96 ~48 ~111 ~111 ~63 1032 224 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~96 ~48 ~111 ~111 ~63 1032 224 984 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~112 ~48 ~111 ~127 ~63 1032 240 984 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~112 ~48 ~111 ~127 ~63 1032 240 984 replace force
