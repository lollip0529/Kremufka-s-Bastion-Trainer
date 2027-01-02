scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~0 ~112 ~111 ~15 ~127 1032 128 1048 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~96 ~1 ~112 minecraft:air if block 1032 129 1048 minecraft:air positioned 1032 128 1048 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~96 ~1 ~112 ~111 ~15 ~127 1032 129 1048 all store success score #rp_section_same kbt.settings run clone ~96 ~ ~112 ~111 ~1 ~127 1032 128 1048 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~0 ~112 ~111 ~15 ~127 1032 128 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~16 ~112 ~111 ~31 ~127 1032 144 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~16 ~112 ~111 ~31 ~127 1032 144 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~32 ~112 ~111 ~47 ~127 1032 160 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~32 ~112 ~111 ~47 ~127 1032 160 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~48 ~112 ~111 ~63 ~127 1032 176 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~48 ~112 ~111 ~63 ~127 1032 176 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~64 ~112 ~111 ~79 ~127 1032 192 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~64 ~112 ~111 ~79 ~127 1032 192 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~80 ~112 ~111 ~95 ~127 1032 208 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~80 ~112 ~111 ~95 ~127 1032 208 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~96 ~112 ~111 ~111 ~127 1032 224 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~96 ~112 ~111 ~111 ~127 1032 224 1048 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~96 ~112 ~112 ~111 ~127 ~127 1032 240 1048 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~96 ~112 ~112 ~111 ~127 ~127 1032 240 1048 replace force
