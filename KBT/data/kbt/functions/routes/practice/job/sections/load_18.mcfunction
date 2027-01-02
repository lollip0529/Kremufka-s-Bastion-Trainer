scoreboard players set #rp_copy kbt.settings 1
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~0 ~32 ~47 ~15 ~47 968 128 968 all
scoreboard players set #rp_floor_air kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 if block ~32 ~1 ~32 minecraft:air if block 968 129 968 minecraft:air positioned 968 128 968 run function kbt:routes/practice/job/check_floor
execute if score #rp_floor_air kbt.settings matches 1 if blocks ~32 ~1 ~32 ~47 ~15 ~47 968 129 968 all store success score #rp_section_same kbt.settings run clone ~32 ~ ~32 ~47 ~1 ~47 968 128 968 replace force
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~0 ~32 ~47 ~15 ~47 968 128 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~16 ~32 ~47 ~31 ~47 968 144 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~16 ~32 ~47 ~31 ~47 968 144 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~32 ~32 ~47 ~47 ~47 968 160 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~32 ~32 ~47 ~47 ~47 968 160 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~48 ~32 ~47 ~63 ~47 968 176 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~48 ~32 ~47 ~63 ~47 968 176 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~64 ~32 ~47 ~79 ~47 968 192 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~64 ~32 ~47 ~79 ~47 968 192 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~80 ~32 ~47 ~95 ~47 968 208 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~80 ~32 ~47 ~95 ~47 968 208 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~96 ~32 ~47 ~111 ~47 968 224 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~96 ~32 ~47 ~111 ~47 968 224 968 replace force
scoreboard players set #rp_section_same kbt.settings 0
execute if score #rp_copy kbt.settings matches 1 store success score #rp_section_same kbt.settings run execute if blocks ~32 ~112 ~32 ~47 ~127 ~47 968 240 968 all
execute if score #rp_copy kbt.settings matches 1 unless score #rp_section_same kbt.settings matches 1 store success score #rp_copy kbt.settings run clone ~32 ~112 ~32 ~47 ~127 ~47 968 240 968 replace force
