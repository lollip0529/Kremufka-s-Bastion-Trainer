scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~0 ~32 ~95 ~15 ~47 1016 128 968 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~80 ~1 ~32 minecraft:air if block 1016 129 968 minecraft:air positioned 1016 128 968 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~80 ~1 ~32 ~95 ~15 ~47 1016 129 968 all store success score #rp_section_same kbt.settings run clone ~80 ~ ~32 ~95 ~1 ~47 1016 128 968 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~0 ~32 ~95 ~15 ~47 1016 128 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~16 ~32 ~95 ~31 ~47 1016 144 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~16 ~32 ~95 ~31 ~47 1016 144 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~32 ~32 ~95 ~47 ~47 1016 160 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~32 ~32 ~95 ~47 ~47 1016 160 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~48 ~32 ~95 ~63 ~47 1016 176 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~48 ~32 ~95 ~63 ~47 1016 176 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~64 ~32 ~95 ~79 ~47 1016 192 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~64 ~32 ~95 ~79 ~47 1016 192 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~80 ~32 ~95 ~95 ~47 1016 208 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~80 ~32 ~95 ~95 ~47 1016 208 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~96 ~32 ~95 ~111 ~47 1016 224 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~96 ~32 ~95 ~111 ~47 1016 224 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~80 ~112 ~32 ~95 ~127 ~47 1016 240 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~80 ~112 ~32 ~95 ~127 ~47 1016 240 968 replace force
