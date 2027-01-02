scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~0 ~0 ~15 ~15 ~15 936 128 936 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~0 ~1 ~0 minecraft:air if block 936 129 936 minecraft:air positioned 936 128 936 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~0 ~1 ~0 ~15 ~15 ~15 936 129 936 all store success score #rp_section_same kbt.settings run clone ~0 ~ ~0 ~15 ~1 ~15 936 128 936 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~0 ~0 ~15 ~15 ~15 936 128 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~16 ~0 ~15 ~31 ~15 936 144 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~16 ~0 ~15 ~31 ~15 936 144 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~32 ~0 ~15 ~47 ~15 936 160 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~32 ~0 ~15 ~47 ~15 936 160 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~48 ~0 ~15 ~63 ~15 936 176 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~48 ~0 ~15 ~63 ~15 936 176 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~64 ~0 ~15 ~79 ~15 936 192 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~64 ~0 ~15 ~79 ~15 936 192 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~80 ~0 ~15 ~95 ~15 936 208 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~80 ~0 ~15 ~95 ~15 936 208 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~96 ~0 ~15 ~111 ~15 936 224 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~96 ~0 ~15 ~111 ~15 936 224 936 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~0 ~112 ~0 ~15 ~127 ~15 936 240 936 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~0 ~112 ~0 ~15 ~127 ~15 936 240 936 replace force
