Treasure Left Wall, Right Wall and Center Back Wall use the same choices as Center Front Wall: Random, BasaltE, Throne and Lava. The controls appear in Bastion Settings, Route Setup and the creator's generation menu. Each wall is independent. Chest controls are ordered Center Treasure, Spawner, Left Wall, Right Wall, Center Front Wall, Center Back Wall.

Optional fields `t_left_wall`, `t_right_wall` and `t_back_wall` use 0 = Random, 1 = BasaltE, 2 = Throne, 3 = Lava. Presets, route setup, sharing recipes and General Practice replay preserve them. Older data without these fields defaults to Random.

The fast Treasure generator consumes the original seeded layout digits before overriding the selected side. Left Wall is `walls_mid_wall_*_2` (`#last_tr_18`), Right Wall is `walls_mid_wall_*_0` (`#last_tr_4`). Center Back Wall is `walls_mid_wall_*_3` (`#last_tr_12`). Its digit order is BasaltE/Lava/Throne. The existing Center Front Wall (`#last_tr_11`, legacy field `t_wall`) and all other layout digits remain unchanged. BasaltE/Throne/Lava correspond to template variants 0/1/2; the right side's packed digit mapping is reversed.

When a selected side changes while the same seeded lower layout is reused, `check_sidewalls` invalidates the extension-cleanup shortcut before placing parts. Returning to Random also checks the actual seeded variant. These checks consume no random values.

Validation: `java tools/CheckTreasureWalls.java .` executes the actual generator selection and cache-check commands across all 100 seeded layouts and all 64 left/right/back combinations, including repeated generations and changing each wall. Placement functions are recorded, not rendered; physical generation and chest clicks still require an in-game check.
