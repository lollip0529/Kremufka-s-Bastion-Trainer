"""Check that both arenas restore every block reachable from a tracked position."""
import itertools
import json
import math
import re
import unittest
from pathlib import Path


PACK = Path(__file__).resolve().parents[1] / "KBT/data/kbt"


def commands(name):
    path = PACK / "functions" / (name + ".mcfunction")
    return [s for s in path.read_text(encoding="utf-8").splitlines() if s and not s.startswith("#")]


def relative(words, origin):
    return tuple(n + int(w[1:] or 0) if w.startswith("~") else int(w) for w, n in zip(words, origin))


def refill_boxes(kind, shift):
    origin = (1000, 0, 0)
    lines = commands(f"arena/buried/refill_type_{kind}")
    if lines[0].startswith("execute "):
        branch = next(line for line in lines if
                      (f"matches {shift} " in line if shift else line.startswith("execute unless")))
        origin = relative(branch.split("positioned ")[1].split()[:3], origin)
        lines = commands(branch.split("function kbt:")[1])
    for line in lines:
        words = line.split()
        yield tuple(zip(relative(words[1:4], origin), relative(words[4:7], origin)))


def volume(box):
    return math.prod(end - start + 1 for start, end in box)


class BuriedBounds(unittest.TestCase):
    def test_spawn_opening(self):
        carve = commands("arena/buried/carve_spawn")
        close = commands("arena/buried/close_spawn")
        captured = {}
        restored = {}
        for line in carve:
            match = re.search(r"if block (~ ~1? ~) minecraft:netherrack .* opening\.(\w+) set value 1b", line)
            if match:
                captured[match[1]] = match[2]
        for line in close:
            match = re.search(r"openings\[0\]\.(\w+) run setblock (~ ~1? ~) minecraft:netherrack", line)
            if match:
                restored[match[1]] = match[2]
        self.assertEqual(len(restored), 2)
        for feet, head in itertools.product((False, True), repeat=2):
            cells = {p for p, enabled in zip(("~ ~ ~", "~ ~1 ~"), (feet, head)) if enabled}
            self.assertEqual({restored[captured[p]] for p in cells}, cells)
        prepare = commands("arena/buried/prepare")
        self.assertLess(prepare.index("function kbt:arena/buried/restore_spawn"),
                        next(i for i, line in enumerate(prepare) if "run function kbt:arena/buried/refill" in line))

    def test_stationary_grace(self):
        spawn = commands("arena/buried/spawn_safe")
        timer = int(next(line for line in spawn if "#buried_grace" in line).split()[-1])
        self.assertGreater(timer, 0)
        self.assertLess(timer, 28)  # Netherrack hardness 0.4, wrong tool penalty 100, early stop at 70%.
        tick = next(line for line in commands("tick_nether") if "remove #buried_grace kbt.settings 1" in line)
        self.assertIn("gamemode=survival", tick)
        self.assertIn("kbt.run=1..2", tick)
        first_move = commands("practice/on_first_move")
        self.assertLess(first_move.index("scoreboard players set @s kbt.run 2"),
                        next(i for i, line in enumerate(first_move) if "run function kbt:arena/buried/watch_players" in line))
        self.assertTrue(any("unless score @s kbt.run matches 1" in line and "#buried_refill" in line
                            for line in commands("arena/buried/watch_hand")))
        fast = json.loads((PACK / "predicates/buried_fast_dig.json").read_text(encoding="utf-8"))
        effects = {effect for t in fast["terms"] for effect in t["predicate"].get("effects", {})}
        self.assertTrue({"minecraft:haste", "minecraft:conduit_power"} <= effects)

    def test_pad_visits(self):
        rules = [line for line in commands("tick_nether") if "x=" in line and "run function kbt:arena/" in line]
        rules += commands("arena/buried/watch_players")
        for active, visitor, mode in itertools.product((0, 1), (0, 1), ("survival", "creative", "spectator")):
            with self.subTest(active=active, visitor=visitor, mode=mode):
                actions = []
                for rule in rules:
                    guard = re.search(r"(if|unless) score #arena_pad kbt.settings matches 1", rule)[1]
                    if (guard == "if") != (active == 1):
                        continue
                    selector = re.search(r"@a\[([^]]+)\]", rule)[1]
                    args = dict(pair.split("=") for pair in selector.split(","))
                    required = args["gamemode"]
                    if (required.lstrip("!") == mode) == required.startswith("!"):
                        continue
                    x = 1000 + 1024 * visitor
                    if int(args["x"]) <= x <= int(args["x"]) + int(args["dx"]):
                        actions.append(rule.split("run function kbt:arena/")[1])
                expected = []
                if mode != "spectator":
                    if active != visitor:
                        expected = ["pad/invalidate_parked"]
                    else:
                        expected = ["mark_creative_dirty" if mode == "creative" else "buried/watch"]
                self.assertEqual(actions, expected)
        self.assertTrue(all(" kbt.parked " in line for line in commands("arena/pad/invalidate_parked")))

    def test_interior_reach(self):
        checks = commands("arena/buried/check_bounds")
        for kind, shifts in enumerate(((0, 1, 2, 3), (0, 1, 4), (0, 1), (0, 1, 3))):
            for shift in shifts:
                with self.subTest(kind=kind, shift=shift):
                    boxes = list(refill_boxes(kind, shift))
                    bounds = [(min(x[0] for x in axis), max(x[1] for x in axis)) for axis in zip(*boxes)]
                    self.assertEqual(sum(map(volume, boxes)), volume(bounds))
                    for a, b in itertools.combinations(boxes, 2):
                        self.assertTrue(any(i > l or k > j for (i, j), (k, l) in zip(a, b)))
                    matching = [line for line in checks if
                                f"#arena_built_type kbt.settings matches {kind} " in line and
                                ("#arena_built_shift" not in line or
                                 f"#arena_built_shift kbt.settings matches {shift} " in line)]
                    self.assertEqual(len(matching), 1)
                    line = matching[0]
                    start = relative(line.split("positioned ")[1].split()[:3], (0, 0, 0))
                    size = [int(x) for x in re.findall(r"d[xyz]=(\d+)", line)]
                    self.assertEqual(len(size), 3)
                    for i, (lo, hi) in enumerate(bounds):
                        self.assertGreaterEqual(start[i], lo + (0 if i == 1 else 10))
                        self.assertLessEqual(start[i] + size[i], hi - 10)

    def test_excursion_sections(self):
        # Check each axis of the cartesian product, including the off-by-one cases at section seams.
        for axis, base in zip("xzy", (936, 936, 128)):
            with self.subTest(axis=axis):
                rows = commands(f"arena/buried/refill_touched_{axis}")
                self.assertEqual(len(rows), 8)
                for index, row in enumerate(rows):
                    lo = base + 16 * index
                    self.assertIn(f"#buried_min_{axis} kbt.settings matches ..{lo + 25} ", row)
                    self.assertIn(f"#buried_max_{axis} kbt.settings matches {lo - 10}.. ", row)
                    op = row.split(" run fill " if axis == "y" else " positioned ")[1].split()
                    start = relative(op[:3], (0, 0, 0))
                    self.assertEqual(start, tuple(index * 16 if c == axis else 0 for c in "xyz"))
                    if axis == "y":
                        self.assertEqual(relative(op[3:6], (0, 0, 0)), (15, index * 16 + 15, 15))
                        self.assertEqual(op[6:], ["minecraft:netherrack", "replace", "#kbt:arena/not_netherrack"])
                    elif axis == "x":
                        self.assertEqual(op[5], "kbt:arena/buried/refill_touched_z")
                    else:
                        self.assertEqual(op[5], "kbt:arena/refill_column")
        self.assertEqual(commands("arena/refill_column"), [
            "execute if score #arena_built_floor kbt.settings matches 2 run function kbt:arena/buried/refill_touched_y",
            "execute unless score #arena_built_floor kbt.settings matches 2 unless score #open_kit_only "
            "kbt.settings matches 1 run function kbt:arena/clear_column",
            "execute unless score #arena_built_floor kbt.settings matches 2 if score #open_kit_only "
            "kbt.settings matches 1 run function kbt:arena/clear_supplies",
        ])
        active = commands("arena/buried/refill_touched")
        for pad, x in enumerate((936, 1960)):
            self.assertIn(("if" if pad else "unless") + " score #arena_pad kbt.settings matches 1", active[pad])
            self.assertIn(f"positioned {x} 128 936 run function kbt:arena/buried/refill_touched_x", active[pad])

    def test_same_type_repairs_use_the_active_builder_origin(self):
        lines = commands("arena/buried/repair_same")
        coverage = next(line for line in lines if line.endswith("set #fix_inside kbt.settings 1"))
        for axis in "xz":
            self.assertIn(f"#fix_min_{axis} kbt.settings matches -38..", coverage)
            self.assertIn(f"#fix_max_{axis} kbt.settings matches ..45", coverage)
        self.assertIn("#fix_max_y kbt.settings matches ..197", coverage)
        self.assertEqual(lines[-1], "execute unless score #fix_inside kbt.settings matches 1 run function kbt:arena/repair")
        build = commands("arena/generate/build")
        for line in build:
            if not line.endswith("run function bastionbuilder:generate"):
                continue
            shift = int(line.split("#gen_shift kbt.settings matches ")[1].split()[0])
            local = {}
            origin = None
            for cmd in lines:
                if "#gen_shift kbt.settings matches " in cmd:
                    span = cmd.split("#gen_shift kbt.settings matches ")[1].split()[0].split("..")
                    if not int(span[0]) <= shift <= int(span[-1]):
                        continue
                if "set #fix_origin " in cmd:
                    origin = int(cmd.split()[-1])
                if " -= #fix_origin " in cmd:
                    local[cmd.split()[3]] = origin
                if cmd.endswith("repair_same_here"):
                    pos = cmd.split("positioned ")[1].split()[:3]
                    self.assertEqual(pos[::2], line.split("positioned ")[1].split()[:3:2])
                    for axis, start in zip("xz", relative(pos, (1000, 0, 0))[::2]):
                        for side in ("min", "max"):
                            self.assertEqual(local[f"#fix_{side}_{axis}"], start)
                    break
            else:
                self.fail(f"Missing repair origin for shift {shift}")

    def test_short_repair_bounds(self):
        repair = commands("arena/repair_at")
        dispatch = next(l for l in commands("arena/repair") if l.endswith("arena/repair_near"))
        for axis, low, high in (("x", 936, 1063), ("y", 128, 255), ("z", 936, 1063)):
            with self.subTest(axis=axis):
                var = f"#buried_{axis} kbt.settings"
                self.assertIn("if score " + var + " matches 0..3", dispatch)
                self.assertIn("scoreboard players remove " + var + " 10", repair)
                self.assertIn(f"execute if score {var} matches ..{low-1} run scoreboard players set {var} {low}", repair)
                self.assertIn(f"execute if score {var} matches {high-22}.. run scoreboard players set {var} {high-23}", repair)
                for pos in range(low - 10, high + 11):
                    origin = max(low, min(pos - 10, high - 23))
                    self.assertLessEqual(origin, max(low, pos - 10))
                    self.assertGreaterEqual(origin + 23, min(high, pos + 13))
        self.assertTrue(any("#arena_pad" in l and l.endswith("kbt.settings 1024") for l in repair))
        self.assertTrue(any("unless score #arena_built_floor" in l and l.endswith("kbt.settings 129") for l in repair))
        fills = [l for l in repair if "run fill" in l]
        self.assertEqual(len(fills), 3)
        self.assertTrue(all("run fill ~ ~ ~ ~23 ~23 ~23 " in l for l in fills))
        self.assertIn("unless score #open_kit_only kbt.settings matches 1", fills[1])
        self.assertEqual(fills[2], fills[1].replace("unless score #open_kit_only", "if score #open_kit_only")
                         .replace("arena/placed_blocks", "arena/supplies"))

    def test_open_placements(self):
        allowed = json.loads((PACK / "predicates/buried_block.json").read_text())
        self.assertEqual(allowed["predicate"]["equipment"]["mainhand"]["tag"], "kbt:arena/placed_blocks")
        handed = set(json.loads((PACK / "tags/items/arena/placed_blocks.json").read_text())["values"])
        tag = json.loads((PACK / "tags/blocks/arena/placed_blocks.json").read_text())
        self.assertEqual(handed, set(tag["values"]))
        self.assertIn("#kbt:arena/supplies", handed)
        supplies = json.loads((PACK / "tags/items/arena/supplies.json").read_text())["values"]
        self.assertEqual(supplies, json.loads((PACK / "tags/blocks/arena/supplies.json").read_text())["values"])
        self.assertTrue(handed.isdisjoint(supplies))
        self.assertIn("minecraft:blackstone", handed)
        self.assertIn("minecraft:cut_sandstone", supplies)
        handed.update(supplies)
        self.assertIn("minecraft:cut_sandstone", handed)
        self.assertTrue(handed.isdisjoint({"minecraft:tnt", "minecraft:sand", "minecraft:gravel"}))
        offhand = json.loads((PACK / "tags/items/arena/offhand.json").read_text())["values"]
        self.assertIn("minecraft:cooked_cod", offhand)
        self.assertNotIn("minecraft:tnt", offhand)
        self.assertTrue(all(line.endswith("air replace #kbt:arena/placed_blocks")
                            for line in commands("arena/clear_column")))
        self.assertIn("run fill ~ ~1 ~", commands("arena/clear_column")[0])
        self.assertEqual(commands("arena/clear_supplies"),
                         [line.replace("arena/placed_blocks", "arena/supplies")
                          for line in commands("arena/clear_column")])
        main, other = json.loads((PACK / "predicates/arena_supplies.json").read_text())
        self.assertEqual(main["predicate"]["equipment"]["mainhand"]["tag"], "kbt:arena/supplies")
        self.assertEqual(other["condition"], "minecraft:inverted")
        self.assertEqual(other["term"]["predicate"]["equipment"]["offhand"]["tag"], "kbt:arena/placed_blocks")
        first, reject = commands("arena/track_open")[:2]
        self.assertIn("unless score #buried_outside kbt.settings matches 1", first)
        self.assertTrue(first.endswith("set #open_kit_only kbt.settings 1"))
        self.assertIn("unless predicate kbt:arena_supplies", reject)
        self.assertTrue(reject.endswith("set #open_kit_only kbt.settings 0"))
        self.assertTrue(any("unless predicate kbt:buried_offhand if data entity @s Inventory[{Slot:-106b}]" in c
                            and c.endswith("set #placed_bounded kbt.settings 0") for c in commands("arena/mark_placed")))


    def test_placement_criteria(self):
        for name in ("placed_block", "ignited_block", "dirty_floor", "dirty_high", "dirty_outer"):
            with self.subTest(name=name):
                path = PACK / "advancements/debug" / (name + ".json")
                advancement = json.loads(path.read_text(encoding="utf-8"))
                criteria = advancement["criteria"]
                self.assertEqual(len(advancement["requirements"]), 1)
                self.assertCountEqual(advancement["requirements"][0], criteria)
                reward = commands(advancement["rewards"]["function"].split(":")[1])
                marker = next(line for line in reward if "advancements=" in line)
                revoke = reward.index(f"advancement revoke @s only kbt:debug/{name}")
                self.assertLess(reward.index(marker), revoke)
                for line in reward[revoke + 1:]:
                    if line.endswith("pad/invalidate_parked"):
                        self.assertIn("if score #pad_owned kbt.settings matches 1 unless score #placed_pad", line)
                    else:
                        self.assertIn("if score #placed_pad kbt.settings = #arena_pad kbt.settings", line)
                flags = re.findall(r"(\w+)=(true|false)", marker)
                for key, criterion in criteria.items():
                    self.assertEqual(key.startswith("pad_"),
                                     all((k == key) == (v == "true") for k, v in flags))
                    if key.startswith("pad_"):
                        continue
                    limits = criterion["conditions"]["location"]["position"]["x"]
                    for end in ("min", "max"):
                        limits[end] += 1024
                    self.assertEqual(criterion, criteria["pad_" + key])


if __name__ == "__main__":
    unittest.main()
