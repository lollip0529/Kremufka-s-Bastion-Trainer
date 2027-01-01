"""Check that a previous structure seed restores the cells selected by that overlay."""
from functools import lru_cache
from itertools import product
from pathlib import Path
import re
import unittest

import nbtlib
import numpy as np


BUILDER = Path(__file__).resolve().parents[1] / "KBT/data/bastionbuilder"
PIECES = ("br/core_lo", "br/wall_base_1", "br/bridge", "hs/wall_base",
          "un/fixed_walls", "un/fixed_right", "tr/upper_lo", "tr/shell")


@lru_cache(None)
def commands(name):
    return (BUILDER / f"functions/internal/fast/{name}.mcfunction").read_text(encoding="utf-8").splitlines()


@lru_cache(None)
def template(name):
    data = nbtlib.load(BUILDER / f"structures/fast/{name}.nbt")
    palette = [str(entry["Name"]) for entry in data["palette"]]
    return [(tuple(map(int, entry["pos"])), palette[entry["state"]]) for entry in data["blocks"]]


def placed(command):
    at = command.split("setblock ")[1].split()[:3]
    offset = dict(re.findall(r"pos([XYZ]):(-?\d+)", command))
    start = [int(pos[1:] or 0) + int(offset.get(axis, 0)) for pos, axis in zip(at, "XYZ")]
    name = re.search(r'name:"bastionbuilder:fast/([^"]+)"', command)[1]
    return [(tuple(a + b for a, b in zip(pos, start)), block) for pos, block in template(name)]


def shifted(line, origin):
    words = line.split()
    index = 0
    while index < len(words):
        if words[index].startswith("~"):
            for pos, offset in enumerate(origin, index):
                n = int(words[pos][1:] or "0") + offset
                words[pos] = f"~{n}" if n else "~"
            index += 3
        else:
            index += 1
    return " ".join(words)


def fill_area(line):
    xyz = [int(w[1:] or "0") for w in line.split("fill ")[1].split()[:6]]
    return set(product(*(range(min(a, b), max(a, b) + 1) for a, b in zip(xyz[:3], xyz[3:]))))


@lru_cache(None)
def full_cells(name):
    return {p for line in commands(name)
            if "structure_block{" in line and "integrity:" not in line
            and "unless score #run_floor" not in line
            for p, block in placed(line) if block != "minecraft:structure_void"}


def piece_cells(line):
    pos, name = line.split("positioned ")[1].split(" run function bastionbuilder:internal/fast/")
    x, y, z = (int(v[1:] or 0) for v in pos.split())
    return {(x + a, y + b, z + c) for a, b, c in full_cells(name)}


def fixed_lower_cells(family):
    if family == "un":
        cells = set()
        for name in ("buried_shell", "buried_base"):
            for line in commands("un/" + name):
                if line.startswith("fill "):
                    cells.update(fill_area(line))
        for i in range(100):
            layout = set()
            for line in commands(f"un/reset/{i}"):
                if "fill " in line:
                    layout.update(fill_area(line))
            for line in commands(f"un/l_{i}"):
                layout.update(piece_cells(line))
            common = common & layout if i else layout
        return cells | common

    cells = set()
    if family == "tr":
        for line in commands("tr/clear_ext"):
            cells.update(fill_area(line))
    elif family == "hs":
        for line in commands("hs/apply"):
            if "hs/stair_air" in line:
                cells.update(p for p, block in placed(line) if block == "minecraft:air")
            elif "hs/p/posts_" in line:
                cells.update(piece_cells(line))
    choices = []
    for line in commands(f"{family}/apply"):
        if "#bb_same bastion.temp matches 0 positioned " in line:
            choices.append(piece_cells(line))
        if line.startswith("scoreboard players operation #last_") and choices:
            cells.update(set.intersection(*choices))
            choices = []
    return cells


@lru_cache(None)
def stables_air():
    return set().union(*(fill_area(c) for c in commands("hs/carve_air") if c.startswith("fill ")))


def after_carve(command):
    if command.endswith(" netherrack"):
        pos = tuple(int(w[1:] or "0") for w in command.split("setblock ")[1].split()[:3])
        if pos in stables_air():
            return command.removesuffix("netherrack") + "air"
    return command



def slot_commands(family):
    slots = {}
    for line in commands(f"{family}/apply"):
        if "if score #bb_clean_fixed" in line and "#last_" in line:
            slot = re.search(r"#last_\w+", line)[0]
            slots[slot] = []
        if "/pc/" not in line or "#bb_same " not in line:
            continue
        x, y, z = line.split("positioned ")[1].split()[:3]
        origin = tuple(int(v[1:] or "0") for v in (x, y, z))
        name = line.split("/fast/")[1]
        steps = [shifted(c, origin) for c in commands(name)
                 if c and not any(token in c for token in ("structure_block{", "redstone_block",
                                                            "seed_sb", "replace gilded_blackstone"))]
        if family == "hs":
            steps = [after_carve(step) for step in steps]
        slots[slot].append(steps)
    return slots


def repeat_commands(family, previous):
    for line in commands(f"{family}/repeat"):
        if line.startswith(("#", "scoreboard ")):
            continue
        test = re.match(r"execute if score (#last_\w+) kbt.settings matches ([\d.]+) (.+)", line)
        if test:
            slot, numbers, tail = test.groups()
            limits = numbers.split("..")
            if not int(limits[0]) <= previous[slot] <= int(limits[-1]):
                continue
            line = tail[4:] if tail.startswith("run ") else "execute " + tail
        yield line


class OverlayTest(unittest.TestCase):
    def test_dirty_repair_covers_every_cell_the_builder_can_miss(self):
        folder = BUILDER.parent / "kbt/functions/arena/buried"
        fixed = (("br", 130, ("core_lo", "core_hi", "wall_base_1", "bridge"), "0_relative"),
                 ("tr", 132, ("shell", "upper_lo", "upper_hi"), None),
                 ("un", 129, ("fixed_walls", "fixed_right"), "housing"),
                 ("hs", 130, ("wall_base",), "3_relative"))
        for i, (family, height, parts, refill) in enumerate(fixed):
            with self.subTest(family=family):
                cells = set.union(*(full_cells(f"{family}/{p}_full") for p in parts))
                if family == "tr":
                    cells.update(full_cells("tr/buried_base"))
                if family != "br":
                    cells.update(fixed_lower_cells(family))
                covered = np.zeros((104, 80, 104), dtype=bool)
                for x, y, z in cells:
                    covered[x + 48, y + height - 128, z + 48] = True

                def cover(line):
                    coords, block = line.split("fill ")[1].split(" minecraft:netherrack replace ")
                    self.assertEqual(block, "#kbt:arena/not_netherrack")
                    nums = [int(v.lstrip("~") or "0") for v in coords.split()]
                    bounds = list(zip(nums[:3], nums[3:]))
                    slices = tuple(slice(a - base, b + 1 - base)
                                   for (a, b), base in zip(bounds, (-48, 128, -48)))
                    self.assertLessEqual(covered[slices].size, 32768)
                    covered[slices] = True
                    return bounds

                if refill:
                    for line in (folder / f"refill_same_{refill}.mcfunction").read_text().splitlines():
                        if line.startswith("fill "):
                            cover(line)
                self.assertGreater(covered.sum(), 50000)
                for line in (folder / f"repair_same_{i}.mcfunction").read_text().splitlines():
                    bounds = cover(line)
                    checks = []
                    for axis, (a, b), lo, hi in zip("xyz", bounds, (-48, 128, -48), (55, 207, 55)):
                        self.assertTrue(lo <= a <= b <= hi)
                        if b < hi:
                            checks.append(f"if score #fix_min_{axis} kbt.settings matches ..{b+10}")
                        if a > lo:
                            checks.append(f"if score #fix_max_{axis} kbt.settings matches {a-10}..")
                    self.assertEqual(line.split(" run fill ")[0], "execute " + " ".join(checks))
                self.assertTrue(covered.all(), f"{(~covered).sum()} cells left unrepaired")

    def test_treasure_center_changes_restore_only_exposed_lava(self):
        shell = dict(template("tr/shell_fixed"))
        centers = [set(dict(template(f"tr/center_{i}"))) for i in range(4)]
        for before, after in product(range(4), repeat=2):
            restored = set()
            variant = "clean" if before == after else "full"
            for line in commands(f"tr/c{after}_{variant}"):
                if "/restore_lava_" not in line:
                    continue
                if "#bb_slot_prev" in line and f"#bb_slot_prev bastion.temp matches {before} " not in line:
                    continue
                for cmd in commands(line.split("/fast/")[1]):
                    self.assertTrue(cmd.endswith(" minecraft:lava"))
                    if cmd.startswith("fill "):
                        restored.update(fill_area(cmd))
                    else:
                        restored.add(tuple(int(v[1:] or 0) for v in cmd.split()[1:4]))
            self.assertEqual(restored, centers[before] - centers[after], (before, after))
            for x, y, z in restored:
                self.assertEqual(shell[x + 15, y + 1, z + 15], "minecraft:lava")

    def test_restore_masks(self):
        seeds = set()
        for piece in PIECES:
            with self.subTest(piece=piece):
                base = dict(placed(commands(piece + "_full")[0]))
                roll = commands(piece)
                if any(c.endswith(f"/{piece}_gild") for c in roll):
                    roll = commands(piece + "_gild") + roll
                undo = commands(piece + "_clean")
                old = [i for i, line in enumerate(undo) if "integrity:" in line]
                new = [i for i, line in enumerate(roll) if "integrity:" in line]
                self.assertTrue(new)
                self.assertEqual(len(old), len(new))
                for i, j in zip(old, new):
                    mask = placed(undo[i])
                    overlay = placed(roll[j])
                    # 1.16.1 sorts each block category by Y, X, Z before drawing one float per entry.
                    self.assertIn({block for _, block in overlay},
                                  ({"minecraft:air"}, {"minecraft:gilded_blackstone"}))
                    self.assertTrue(all(block in {"minecraft:blackstone", "minecraft:polished_blackstone_bricks",
                                                  "minecraft:cracked_polished_blackstone_bricks"}
                                        for _, block in mask))
                    self.assertCountEqual((p for p, _ in mask), (p for p, _ in overlay))
                    self.assertTrue(all(base[p] == block for p, block in mask))
                    self.assertEqual(undo[i].split("integrity:")[1].split(",")[0],
                                     roll[j].split("integrity:")[1].split(",")[0])
                    saved = re.fullmatch(r"scoreboard players operation (\S+) bastion.temp = #bb_ov_rng bastion.temp",
                                         roll[j + 2])[1]
                    self.assertNotIn(saved, seeds)
                    seeds.add(saved)
                    target = " ".join(undo[i].split()[1:4])
                    self.assertEqual(undo[i + 1], f"execute store result block {target} seed long 1 "
                                                  f"run scoreboard players get {saved} bastion.temp")

    def test_repeat_slot_commands(self):
        for family, group in (("hs", 14), ("tr", 23)):
            slots = slot_commands(family)
            self.assertEqual(len(slots), 40 if family == "hs" else 23)
            for layout in range(1, 101):
                with self.subTest(family=family, layout=layout):
                    words = [int(c.split()[-1]) for c in commands(f"{family}/sel_{(layout - 1) // 10}")
                             if f"matches {layout} " in c]
                    previous = {}
                    expected = []
                    for i, (slot, cases) in enumerate(slots.items()):
                        words[i // group], n = divmod(words[i // group], len(cases))
                        expected.extend(cases[n])
                        previous[slot] = n
                    self.assertFalse(any(words))
                    self.assertEqual(list(repeat_commands(family, previous)), expected)

    def test_stable_stair_air(self):
        program = commands("hs/apply")
        mask = dict(placed(next(c for c in program if "/hs/stair_air" in c)))
        self.assertEqual(set(mask.values()), {"minecraft:air"})
        boxes = []
        count = 0
        box = None
        for line in program:
            if "if score #bb_clean_fixed" in line and "#last_hs_" in line:
                box = None
            if line.endswith(" air replace minecraft:lava"):
                self.assertIn("if score #bb_same bastion.temp matches 0", line)
                self.assertIn("if score #run_floor kbt.settings matches 2", line)
                box = fill_area(line)
                boxes.append(box)
            if not box or "/fast/hs/p/" not in line:
                continue
            origin = tuple(int(v[1:] or "0") for v in line.split("positioned ")[1].split()[:3])
            piece = commands(line.split("/fast/")[1])
            load = next(c for c in piece if "/hs/pb/" in c)
            cells = dict(placed(shifted(load, origin)))
            self.assertFalse(cells.keys() & mask.keys())
            self.assertTrue(box <= cells.keys() | mask.keys())
            count += 1
        self.assertEqual((len(boxes), count, len(mask)), (4, 20, 3282))
        self.assertTrue(mask.keys() <= set.union(*boxes))

    def test_bridge_upper(self):
        core = dict(placed(commands("br/core_hi_full")[0]))
        changes = [placed(line) for line in commands("br/core_hi_roll") if "integrity:" in line]
        undo = [placed(line) for line in commands("br/core_hi_clean") if "structure_block{" in line]
        self.assertEqual(len(changes), 3)
        self.assertEqual(len(undo), 2)
        self.assertEqual({p for p, _ in undo[0]}, {p for cells in changes[1:] for p, _ in cells})
        self.assertEqual([p for p, _ in undo[1]], [p for p, _ in changes[0]])
        self.assertTrue(all(core[p] == block for cells in undo for p, block in cells))
        self.assertIn("integrity:0.01f", commands("br/core_hi_clean")[2])
        self.assertIn("integrity:0.01f", commands("br/core_hi_roll")[0])

    def test_stables_mob_clearance(self):
        covered = set(stables_air())
        for line in commands("hs/apply"):
            if "/hs/p/" not in line:
                continue
            origin = tuple(int(w[1:] or "0") for w in line.split("positioned ")[1].split()[:3])
            piece = commands(line.split("/fast/")[1])
            loader = next(c for c in piece if "/hs/pb/" in c)
            covered.update(dict(placed(shifted(loader, origin))))

        clearance = set()
        for line in commands("hs/repeat"):
            if "/place/mobs/" not in line:
                continue
            origin = tuple(int(w[1:] or "0") for w in line.split("positioned ")[1].split()[:3])
            offsets = product(range(-1, 2), range(3), range(-1, 2)) if line.endswith("/hoglin") else [(0, 0, 0), (0, 1, 0)]
            clearance.update(tuple(a + b for a, b in zip(origin, delta)) for delta in offsets)
        path = BUILDER / "functions/internal/place/hoglin_stable/lower/lower/random_lower/rot_0.mcfunction"
        fixes = [fill_area(line) for line in path.read_text().splitlines() if "netherrack replace minecraft:air" in line]
        self.assertEqual(set.union(*fixes), clearance - covered)
        clean = [fill_area(line) for line in path.read_text().splitlines()
                 if line.startswith("execute if score #bb_buried_same kbt.settings matches 1 run fill ")]
        self.assertEqual(set.union(*clean), clearance - covered)


    def test_extension_overlap(self):
        shell = next(c for c in commands("tr/shell") if 'name:"bastionbuilder:fast/tr/sh_fgild"' in c)
        gilding = set(dict(placed(shell)))
        repeat = commands("tr/reuse_ext")
        for index in range(100):
            original = fill_area(commands(f"tr/exc_{index}")[0])
            now = set().union(*(fill_area(c) for c in repeat if f"matches {index + 1} " in c))
            self.assertEqual(original & gilding, now & gilding, index)
            self.assertTrue(now <= original)

    def test_bridge_lava_gild(self):
        capture = commands("br/core_lo_gild")
        fields = {tuple(line.split()[3:6]): int(line.split()[-1])
                  for line in capture if "players add #bb_br_lo_mask" in line}
        self.assertCountEqual(fields.values(), (1, 2, 4))
        restore = [line for line in commands("br/core_lo") if "score #bb_br_lo_mask" in line]
        for value in range(8):
            restored = set()
            for line in restore:
                limits = line.split("matches ")[-1].split()[0].split("..")
                if int(limits[0]) <= value <= int(limits[-1] or 7):
                    self.assertTrue(line.endswith(" gilded_blackstone"))
                    restored.add(tuple(line.split("setblock ")[1].split()[:3]))
            self.assertEqual(restored, {p for p, flag in fields.items() if flag & value})

    def test_top_gold_restore(self):
        capture = commands("tr/upper_hi_roll")
        restore = commands("tr/upper_hi_repeat")
        gold = {p for p, block in placed(commands("tr/upper_hi_clean")[0]) if block == "minecraft:gold_block"}
        holes = {}
        for line in capture:
            if "players add #bb_tr_hi_mask" in line:
                coords = tuple(int(v[1:]) for v in line.split()[3:6])
                holes[coords] = int(line.split()[-1])
        self.assertEqual(set(holes), gold)
        self.assertCountEqual(holes.values(), (1 << i for i in range(len(gold))))
        steps = [re.fullmatch(r"execute if score #bb_holes bastion.temp matches (\d*)\.\.(\d*) run (.+)", line)
                 for line in restore if "run " in line]
        for bits in (0, 4095, 1365, 2730, *holes.values()):
            with self.subTest(mask=bits):
                mask = bits
                blocks = {}
                for low, high, cmd in (step.groups() for step in steps):
                    if not int(low or 0) <= mask <= int(high or 4095):
                        continue
                    if cmd.startswith("scoreboard players remove "):
                        mask -= int(cmd.split()[-1])
                    else:
                        coords = tuple(int(v[1:]) for v in cmd.split()[1:4])
                        blocks[coords] = cmd.split()[4]
                expected = {p: "air" if bits & flag else "gold_block" for p, flag in holes.items()}
                self.assertEqual(blocks, expected)

    def test_buried_air(self):
        fill = set().union(*(fill_area(c) for c in commands("tr/clear_ext")))
        nbt = dict(placed(commands("tr/buried_base")[0]))
        self.assertEqual(set(nbt.values()), {"minecraft:air"})
        self.assertFalse(fill & nbt.keys())
        self.assertEqual(len(fill | nbt.keys()), 34522)
        flow = set().union(*(fill_area(c) for c in commands("tr/clear_flow_lava") if c.startswith("fill ")))
        inner = set().union(*(fill_area(c) for c in commands("tr/clear_inner_lava")))
        self.assertEqual(len(flow | inner), 12971)
        self.assertFalse(inner - flow - fill)


if __name__ == "__main__":
    unittest.main()
