Treasure Block Decay uses cracked polished blackstone bricks in slot 16 of Bastion Settings. Choices are Off (0), x1 (1, default) and x2 (2). Route Setup and creator generation menus expose the same choices.

Optional field `t_decay` is preserved by presets, route setup, sharing recipes and General Practice replay. Missing data defaults to x1, preserving existing generation.

Only air-removal overlays change: 17 air-only structure templates used in 34 full/cached generation passes. Off prevents their redstone activation. x1 preserves their original integrity. x2 doubles the integrity before activation. Seed advancement remains unchanged in all three modes. Gilded-blackstone overlays retain their original probabilities.

Cached generation restores the full set of possible decay targets through `sh_decay_base` and `upper_hi_ar` before applying the next overlays. This also repairs holes when changing from x2 to Off.

Run `powershell -NoProfile -ExecutionPolicy Bypass -File tools/check-treasure-decay.ps1`. The checker reads the actual NBT palettes and block positions, validates the Off/x1/x2 commands, checks unchanged gold overlays and confirms that 18,675 initially solid decay targets have matching restoration blocks. It also checks x1 defaults for older settings. Visual generation and chest interaction still need an in-game check.
