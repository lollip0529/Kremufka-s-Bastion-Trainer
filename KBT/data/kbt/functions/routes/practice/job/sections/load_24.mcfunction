scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~0 ~0 ~63 ~15 ~15 984 128 936 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~48 ~1 ~0 minecraft:air if block 984 129 936 minecraft:air positioned 984 128 936 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~48 ~1 ~0 ~63 ~15 ~15 984 129 936 all store success score #rp_section_same kbt.settings run clone ~48 ~ ~0 ~63 ~1 ~15 984 128 936 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~0 ~0 ~63 ~15 ~15 984 128 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~16 ~0 ~63 ~31 ~15 984 144 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~16 ~0 ~63 ~31 ~15 984 144 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~32 ~0 ~63 ~47 ~15 984 160 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~32 ~0 ~63 ~47 ~15 984 160 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~48 ~0 ~63 ~63 ~15 984 176 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~48 ~0 ~63 ~63 ~15 984 176 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~64 ~0 ~63 ~79 ~15 984 192 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~64 ~0 ~63 ~79 ~15 984 192 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~80 ~0 ~63 ~95 ~15 984 208 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~80 ~0 ~63 ~95 ~15 984 208 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~96 ~0 ~63 ~111 ~15 984 224 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~96 ~0 ~63 ~111 ~15 984 224 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~48 ~112 ~0 ~63 ~127 ~15 984 240 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~48 ~112 ~0 ~63 ~127 ~15 984 240 936 replace force
