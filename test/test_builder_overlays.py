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
def full_cells(name, unconditional=False):
    return {p for line in commands(name)
            if "structure_block{" in line and "integrity:" not in line
            and "unless score #run_floor" not in line
            and (not unconditional or line.startswith("setblock "))
            for p, block in placed(line) if block != "minecraft:structure_void"}


def piece_cells(line):
    pos, name = line.split("positioned ")[1].split(" run function bastionbuilder:internal/fast/")
    x, y, z = (int(v[1:] or 0) for v in pos.split())
    return {(x + a, y + b, z + c) for a, b, c in full_cells(name)}


def fixed_lower_cells(family, same_type=True):
    if family == "un":
        cells = set()
        for name in (("buried_shell", "buried_base") if same_type else ("buried_base",)):
            for line in commands("un/" + name):
                if line.startswith("fill "):
                    cells.update(fill_area(line))
        for i in range(100):
            layout = set()
            for line in commands(f"un/reset/{i}"):
                if line.startswith("fill ") or (same_type and "fill " in line):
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
    def test_housing_lava_reset(self):
        arena = BUILDER.parent / "kbt/functions/arena"

        def lines(name):
            return (arena / (name + ".mcfunction")).read_text(encoding="utf-8").splitlines()

        def area(rows):
            cleared = set()
            protected = {}
            for line in rows:
                if "fill " in line:
                    self.assertTrue(line.endswith(" air replace minecraft:lava"))
                    coords = [int(v.lstrip("~") or 0) for v in line.split("fill ")[1].split()[:6]]
                    cleared.update(product(*(range(a, b + 1) for a, b in zip(coords, coords[3:]))))
                if "positioned " in line:
                    origin = tuple(int(v.lstrip("~") or 0) for v in line.split("positioned ")[1].split()[:3])
                    for row in lines(line.split("/")[-1]):
                        cmd = "fill " + row.split("fill ")[1]
                        level = int(re.fullmatch(r"fill .* air replace minecraft:lava\[level=(\d+)\]", cmd)[1])
                        protected.setdefault(level, set()).update(fill_area(shifted(cmd, origin)))
            return cleared, protected

        self.assertIn("execute if score #arena_housing_lava kbt.settings matches 1 "
                      "run function kbt:arena/clear_housing_lava", lines("clear_dynamic_2"))
        source = next(line for line in lines("generate/housing_lava") if line.endswith("lava[level=0]"))
        source = tuple(int(v.lstrip("~") or 0) for v in source.split("setblock ")[1].split()[:3])
        reset = [line for line in lines("clear_housing_lava") if not line.startswith("#")]
        clean = [line for line in reset if "if score #bb_clean_fixed kbt.settings matches 1 run fill " in line]
        self.assertEqual([line for line in reset if line not in clean],
                         ["execute unless score #bb_clean_fixed kbt.settings matches 1 "
                          "run function kbt:arena/clear_housing_lower"])
        spill, _ = area(clean)
        edited, protected = area(lines("clear_housing_lower"))

        # Farthest cells lava reached from this source in 1.16.1 with both origins and all 100 layouts.
        reached = {(-14, 174, 1017), (-11, 159, 1013), (-15, 153, 1017), (-8, 153, 1016), (-11, 153, 1021),
                   (-13, 142, 1023), (-22, 135, 1014), (-10, 132, 1011), (-6, 130, 1014), (-22, 129, 1017),
                   (-14, 129, 1009), (-8, 129, 1027), (-1, 129, 1019)}
        self.assertEqual(source, (-14, 174, 1017))
        self.assertLessEqual(reached, spill)
        self.assertEqual(set(protected), set(range(1, 9)))
        for points in protected.values():
            self.assertTrue({(-5, 151, 1011), (-4, 137, 1011), (-5, 133, 1011)} <= points)
            # Edits must not leave lava that an undisturbed reset would have removed.
            self.assertLessEqual(spill, edited | points)
        for call in {c for i in range(100) for c in commands(f"un/l_{i}")}:
            origin = tuple(int(v[1:] or 0) for v in call.split()[2:5])
            piece = commands(call.split("/fast/")[1])
            base = next(c for c in piece if "/un/p/" in c)
            for (x, y, z), block in placed(shifted(base, origin)):
                if block == "minecraft:lava":
                    for offset in (-8, 0):
                        self.assertNotIn((x + offset, y + 129, z + 1000 + offset), spill | edited)

    def test_open_housing_skips_only_solid_cells(self):
        def area(rows):
            cleared = set()
            for line in rows:
                if not line.startswith("fill "):
                    continue
                self.assertTrue(line.endswith(" air replace #kbt:arena/not_air"))
                x, y, z, a, b, c = (int(n.lstrip("~") or 0) for n in line.split()[1:7])
                cleared.update(product(range(x, a + 1), range(y - 129, b - 128), range(z, c + 1)))
            return cleared

        full = area(commands("un/clear_open"))
        self.assertEqual(len(full), 46 * 24 * 46)
        program = commands("un/clear_mask")
        shared = area(program)
        self.assertEqual(program[-1], "setblock ~ ~1 ~ redstone_block")
        choices = [line for line in program if "structure_block{" in line]
        self.assertEqual(len(choices), 100)
        plain = {"minecraft:" + name for name in ("basalt", "polished_basalt", "blackstone",
                 "chiseled_polished_blackstone", "polished_blackstone_bricks", "cracked_polished_blackstone_bricks")}
        for i, load in enumerate(choices):
            self.assertTrue(load.startswith(f"execute if score units_lower bastion.temp matches {i + 1} "
                                            "run setblock ~ ~ ~ structure_block{"))
            holes = {pos for pos, block in placed(load) if block == "minecraft:air"}
            self.assertEqual(len(holes), len(placed(load)))
            self.assertEqual(holes & shared, {(0, 0, 0), (0, 1, 0)})
            self.assertLessEqual(shared | holes, full)
            held = full - shared - holes
            solid = set()
            for call in commands(f"un/l_{i}"):
                origin = tuple(int(n[1:] or 0) for n in call.split()[2:5])
                piece = commands(call.split("/fast/")[1])
                base, = [line for line in piece if 'name:"bastionbuilder:fast/un/p/' in line]
                self.assertTrue(base.startswith("execute unless score #run_floor kbt.settings matches 2 run "))
                self.assertNotIn("integrity:", base)
                for pos, block in placed(shifted(base, origin)):
                    if block in {"minecraft:chest", "minecraft:spawner", "minecraft:lava"}:
                        self.assertIn(pos, shared)
                    if pos in held:
                        self.assertIn(block, plain)
                        self.assertNotIn(pos, solid)
                        solid.add(pos)
            self.assertEqual(len(held), len(solid), i)

    def test_switches_skip_only_cells_written_by_every_incoming_layout(self):
        root = BUILDER.parent / "kbt/functions/arena"
        origins = ((991, 130, 991), (991, 132, 992), (992, 129, 992), (991, 130, 991))
        parts = (("br", ("core_lo", "core_hi", "wall_base_1", "bridge")),
                 ("tr", ("shell", "upper_lo", "upper_hi")),
                 ("un", ("fixed_walls", "fixed_right")), ("hs", ("wall_base",)))

        def mask(name, origin):
            grid = np.zeros((128, 128, 128), dtype=bool)
            ending = (" minecraft:netherrack replace #kbt:arena/not_netherrack" if name.startswith("buried/")
                      else " air replace #kbt:arena/not_air")
            for line in (root / (name + ".mcfunction")).read_text().splitlines():
                self.assertTrue(line.startswith("fill "))
                self.assertTrue(line.endswith(ending))
                coords = [int(w[1:] or 0) + origin[i % 3] if w.startswith("~") else int(w)
                          for i, w in enumerate(line.split()[1:7])]
                for a, b, base in zip(coords[:3], coords[3:], (936, 128, 936)):
                    self.assertTrue(base <= a <= b < base + 128)
                slices = tuple(slice(a - base, b + 1 - base)
                               for a, b, base in zip(coords[:3], coords[3:], (936, 128, 936)))
                self.assertTrue(0 < grid[slices].size <= 32768)
                self.assertFalse(grid[slices].any())
                grid[slices] = True
            return grid

        center = (1000, 0, 1000)
        previous = [mask("buried/refill_type_2", center) if i == 2 else
                    mask(f"buried/refill_type_{i}_relative", origin) for i, origin in enumerate(origins)]
        def verify(before, after, cells, origin):
            written = np.zeros_like(before)
            coords = np.array(list(cells)) + origin - (936, 128, 936)
            written[tuple(coords.T)] = True
            self.assertFalse((after & ~before).any())
            self.assertTrue((before & ~after).any())
            self.assertFalse((before & ~after & ~written).any())

        for j, i in ((1, 0), (2, 0), (2, 3), (3, 0), (3, 2)):
            with self.subTest(previous=j, incoming=i, floor="open"):
                family, pieces = parts[i]
                cells = set.union(*(full_cells(f"{family}/{piece}_full", unconditional=True) for piece in pieces))
                before = (mask("reset_type_2", center) if j == 2 else
                          mask(f"reset_type_{j}_relative", origins[j]))
                verify(before, mask(f"switch/{j}_{i}", center), cells, origins[i])

        for i, (family, pieces) in enumerate(parts):
            cells = set.union(*(full_cells(f"{family}/{piece}_full") for piece in pieces))
            if family == "tr":
                cells.update(full_cells("tr/buried_base"))
            if family != "br":
                cells.update(fixed_lower_cells(family, same_type=False))
            for j, before in enumerate(previous):
                if j == i:
                    continue
                with self.subTest(previous=j, incoming=i):
                    verify(before, mask(f"buried/switch/{j}_{i}", center), cells, origins[i])

    def test_bridge_core_flow(self):
        def contents(name):
            data = nbtlib.load(BUILDER / f"structures/fast/br/{name}.nbt")
            self.assertFalse(data["entities"])
            return {tuple(map(int, b["pos"])): data["palette"][b["state"]] for b in data["blocks"]}

        for name, pos in (("core_lo", (0, 0, 16)), ("core_hi", (0, 10, 8))):
            full = contents(name)
            x, y, z = pos
            expected = {p: state for p, state in full.items()
                        if state["Name"] == "minecraft:lava" or p in (pos, (x, y + 1, z))}
            self.assertEqual(contents(name + "_flow"), expected)
            original = commands("br/" + name + "_full")
            partial = commands("br/" + name + "_flow")
            self.assertEqual([line.replace(name + '_flow"', name + '"') for line in partial
                              if not line.startswith("#")], original)
            self.assertIn(f"if score #west_used kbt.settings matches 1 run function "
                          f"bastionbuilder:internal/fast/br/{name}_flow", commands("br/" + name)[0])

    def test_bridge_core_outside_western_repairs(self):
        fixed = set.union(*(full_cells(f"br/{p}_full") for p in ("core_lo", "core_hi", "wall_base_1")))
        self.assertEqual(min(x for x, y, z in fixed), -5)
        self.assertTrue(full_cells("br/bridge_full").isdisjoint(fixed))
        folder = BUILDER.parent / "kbt/functions/arena/buried"
        check = (folder / "repair_same_here.mcfunction").read_text()
        self.assertIn("if score #fix_max_x kbt.settings matches ..-20 run scoreboard players set #west_used", check)
        for file in ("repair_same_0", "refill_same_0_relative"):
            for line in (folder / (file + ".mcfunction")).read_text().splitlines():
                x, y, z, a, b, c = (int(v.lstrip("~") or 0) for v in line.split("fill ")[1].split()[:6])
                if file == "repair_same_0" and x > -10:
                    self.assertIn(f"if score #fix_max_x kbt.settings matches {x - 10}..", line)
                    continue
                changed = product(range(x, a + 1), range(y - 130, b - 129), range(z, c + 1))
                self.assertTrue(fixed.isdisjoint(changed), line)

    def test_bridge_lava_reset(self):
        arena = BUILDER.parent / "kbt/functions/arena"
        core = {}
        levels = {}
        for name, origin in (("core_lo", (0, 130, -16)), ("core_hi", (-5, 162, 0))):
            for line in commands(f"br/{name}_full"):
                if "structure_block{" in line:
                    core.update({(x, y + 130, z): block.removeprefix("minecraft:")
                                 for (x, y, z), block in placed(line)})
            flow = nbtlib.load(BUILDER / f"structures/fast/br/{name}_flow.nbt")
            for block in flow["blocks"]:
                state = flow["palette"][block["state"]]
                if state["Name"] == "minecraft:lava":
                    pos = tuple(a + int(b) for a, b in zip(origin, block["pos"]))
                    levels[pos] = int(state["Properties"]["level"])

        def writes(name, floor, dry, clean=1):
            scores = {"bb_clean_fixed": clean, "run_floor": floor, "bb_br_lo_dry": dry}
            for line in (arena / (name + ".mcfunction")).read_text().splitlines():
                if not line or line.startswith("#"):
                    continue
                if line.startswith("execute "):
                    guard, line = line.split(" run ")
                    _, mode, _, key, _, _, target = guard.split()
                    if (mode == "if") != (scores[key[1:]] == int(target)):
                        continue
                if line.startswith("function "):
                    yield from writes(line.split("/")[-1], floor, dry, clean)
                    continue
                words = line.split()
                start = tuple(int(v.lstrip("~") or 0) for v in words[1:4])
                if words[0] == "setblock":
                    yield start, words[4]
                else:
                    self.assertEqual(words[0], "fill")
                    end = tuple(int(v.lstrip("~") or 0) for v in words[4:7])
                    for pos in product(*(range(a, b + 1) for a, b in zip(start, end))):
                        yield pos, words[7]

        # Bridge 425019 after 41 Nether ticks, before regenerating 424242 in place.
        spills = {(-1, 8): (159, 160, 161, 162), (3, 21): (161,), (3, 26): (186, 187),
                  (3, 27): (186, 187), (3, 28): (186, 187), (4, 20): (159,), (4, 21): (159, 160, 161),
                  (5, 20): (159,), (5, 21): (159, 160, 161), (5, 3): (171,), (6, 4): (171, 178),
                  (7, 10): (162,), (7, 3): (171,), (7, 4): (171,), (7, 5): (178,), (7, 6): (178,),
                  (8, 24): (166, 167, 168), (8, 3): (171,), (8, 4): (171,), (9, 24): (166, 167, 168),
                  (9, 25): (166,), (9, 4): (171,), (11, 24): (169,), (12, 7): (165, 166, 167, 168),
                  (12, 24): (169,), (14, 21): (161, 162), (14, 7): (165, 166, 167, 168),
                  (15, 14): (154, 155), (15, 15): (154,)}
        flow_cells = set(levels)
        for floor in range(3):
            with self.subTest(floor=floor):
                reset = dict(writes("clear_dynamic_0_relative", floor, 1))
                flow_cells.update(reset)
                holes = dict(writes("clear_dynamic_0_relative", floor, 0))
                self.assertLessEqual(reset.items(), holes.items())
                for pos, level in levels.items():
                    if 0 < level < 8:
                        self.assertEqual(reset.get(pos), f"lava[level={level}]", pos)
                for pos, block in holes.items():
                    if pos in levels:
                        self.assertEqual(block, f"lava[level={levels[pos]}]", pos)
                    else:
                        self.assertEqual(block, core.get(pos, "netherrack" if floor == 2 else "air"), pos)
                # Seed -143028825 opens a hole at (14, 154, 15).
                for x in range(13, 16):
                    self.assertEqual(reset.get((x, 155, 15)), "air")
                # Air rolls in the entrance can also drain into the rooms below it.
                pockets = {(6, 20): (157, 158), (7, 18): (155, 157), (7, 19): (157, 158),
                           (7, 20): (158, 160), (8, 17): (157, 157), (8, 18): (157, 157),
                           (8, 19): (157, 158), (8, 20): (158, 161), (13, 20): (156, 160),
                           (13, 28): (160, 160), (16, 24): (160, 161), (16, 25): (160, 161)}
                if floor == 2:
                    pockets.update({(16, 22): (155, 159), (16, 23): (159, 160)})
                for (x, z), (low, high) in pockets.items():
                    for y in range(low, high + 1):
                        self.assertEqual(holes.get((x, y, z)), "air", (x, y, z))
                if floor != 2:
                    for (x, z), ys in spills.items():
                        for y in ys:
                            self.assertEqual(reset.get((x, y, z)), "air", (x, y, z))
                    self.assertEqual(reset.get((-7, 129, 8)), "air")
                    dirty = dict(writes("clear_dynamic_0_relative", floor, 1, 0))
                    east = {(16, y, z) for z in (14, 15, 24, 25, 26, 27)
                            for y in range(129, 154 if z < 24 else 162)}
                    east.update({(9, 129, 14), (23, 129, 14), (16, 129, 7), (16, 129, 34)})
                    for pos in east:
                        self.assertEqual(holes.get(pos), "air", pos)
                        self.assertEqual(dirty.get(pos), "air", pos)

        # Only holes beside or below the flow can fill with lava between runs.
        adjacent = {(x + dx, y - 130 + dy, z + dz) for x, y, z in flow_cells
                    for dx, dy, dz in ((1, 0, 0), (-1, 0, 0), (0, 0, 1), (0, 0, -1), (0, -1, 0))}
        guarded = {tuple(int(w[1:] or 0) for w in line.split()[3:6])
                   for line in commands("br/core_lo_check")
                   if line.endswith("air run scoreboard players set #bb_br_lo_dry bastion.temp 0")}
        for piece in ("core_lo_air", "core_hi_roll", "wall_base_1_gild"):
            overlay, = [line for line in commands("br/" + piece) if '_ov1"' in line]
            holes = set(dict(placed(overlay)))
            self.assertEqual(holes & adjacent, guarded if piece == "core_lo_air" else set(), piece)

        # Full Lava Fix may overwrite a rolled hole even before lava flows into it.
        fixed = set()
        positions = arena / "lava_fix/full/generate_structures.mcfunction"
        for line in positions.read_text().splitlines():
            if not line.startswith("execute positioned "):
                continue
            origin = tuple(int(w[1:] or 0) for w in line.split()[2:5])
            piece = line.split("/")[-2]
            for stage in ("setup", "activate", "clean"):
                data = nbtlib.load(BUILDER / f"structures/lava_fix/{stage}/{piece}.nbt")
                for block in data["blocks"]:
                    if data["palette"][block["state"]]["Name"] != "minecraft:structure_void":
                        fixed.add(tuple(a + int(b) for a, b in zip(origin, block["pos"])))
        holes = set(dict(placed(commands("br/core_lo_air")[0])))
        self.assertLessEqual(holes & fixed, guarded)
        for pad in ("buried", "lava"):
            swap = (arena / f"pad/swap_{pad}.mcfunction").read_text()
            self.assertIn("#bb_br_lo_dry bastion.temp >< #bb_br_lo_dry ", swap)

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

    def test_treasure_lava_reset(self):
        upper = dict(placed(commands("tr/upper_lo_full")[0]))
        holes = {(x, y - 1, z) for (x, y, z), block in upper.items()
                 if block == "minecraft:lava" and (x, y - 1, z) not in upper}
        levels = {}
        for line in commands("tr/apply"):
            if "/tr/p/walls_mid_wall_" not in line:
                continue
            origin = tuple(int(v[1:] or 0) for v in line.split("positioned ")[1].split()[:3])
            name = line.split("/fast/")[1]
            wall = nbtlib.load(BUILDER / f"structures/fast/{name}.nbt")
            cells = placed(shifted(commands(name)[0], origin))
            for (pos, block), entry in zip(cells, wall["blocks"]):
                if block == "minecraft:lava":
                    level = int(wall["palette"][entry["state"]]["Properties"]["level"])
                    if 0 < level < 8:
                        levels[pos] = f"lava[level={level}]"

        cleared = set()
        restored = {}
        for line in commands("tr/clear_flow_lava"):
            if line.startswith("execute unless score #run_floor kbt.settings matches 2 run fill "):
                self.assertTrue(line.endswith(" air replace minecraft:lava"))
                cleared.update(fill_area(line))
            if line.startswith("execute if block "):
                guard, write = line.split(" run setblock ")
                coords, block = write.rsplit(" ", 1)
                self.assertEqual(guard, f"execute if block {coords} lava[level=1]")
                restored[tuple(int(v[1:]) for v in coords.split())] = block
        self.assertEqual(cleared, holes)
        self.assertEqual(restored, levels)

    def test_treasure_extensions_stay_inside_reset(self):
        # A wall that is kept is not rebuilt, so blocks an old extension left in it would stay.
        cleared = set().union(*(fill_area(line) for line in commands("tr/clear_ext")))
        for i in range(100):
            base = commands(f"tr/ex_{i}")[0]
            self.assertLessEqual({pos for pos, _ in placed(base)}, cleared, i)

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
                if any(c.endswith(f"/{piece}_air") for c in roll):
                    roll = roll + commands(piece + "_air")
                undo = commands(piece + "_clean")
                old = [i for i, line in enumerate(undo) if "integrity:" in line]
                new = [i for i, line in enumerate(roll) if "integrity:" in line]
                if piece in ("br/core_lo", "br/wall_base_1"):
                    gild = dict(placed(roll[new.pop(0)]))
                    self.assertEqual(set(gild.values()), {"minecraft:gilded_blackstone"})
                    self.assertTrue(all(base[p] == "minecraft:blackstone" for p in gild))
                    self.assertNotIn("minecraft:gilded_blackstone", base.values())
                    cleared = set()
                    for line in undo:
                        if not line.endswith(" blackstone replace gilded_blackstone"):
                            continue
                        box = fill_area(line)
                        self.assertFalse(box & cleared)
                        bounds = [range(min(v), max(v) + 1) for v in zip(*(box & gild.keys()))]
                        self.assertEqual(box, set(product(*bounds)))
                        cleared.update(box)
                    self.assertLessEqual(gild.keys(), cleared)
                    for other in ("br/core_lo", "br/core_hi", "br/bridge", "br/wall_base_1"):
                        if piece != other:
                            self.assertTrue(cleared.isdisjoint(full_cells(other + "_full")))
                    self.assertFalse(any(x < 0 or (y >= 24 and not 0 <= z < 32)
                                         for x, y, z in cleared))
                self.assertTrue(new)
                self.assertEqual(len(old), len(new))
                for i, j in zip(old, new):
                    k = i + 1
                    if "#t_decay" in roll[j + 1]:
                        # Undo the amount the last shell used, which can differ from the current setting.
                        self.assertEqual(undo[k], roll[j + 1].replace("#t_decay kbt.settings", "#bb_tr_decay bastion.temp"))
                        k += 1
                        self.assertEqual(undo[k + 1], roll[j + 4].replace("#t_decay kbt.settings", "#bb_tr_decay bastion.temp"))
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
                                         roll[j + k - i + 1])[1]
                    self.assertNotIn(saved, seeds)
                    seeds.add(saved)
                    target = " ".join(undo[i].split()[1:4])
                    self.assertEqual(undo[k], f"execute store result block {target} seed long 1 "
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

    def test_stables_lava_pools(self):
        # Derive the cached choice and its world offsets from the actual slot dispatch.
        expected = {}
        for line in commands("hs/apply"):
            if "= #last_hs_" in line:
                slot = line.split("= ")[1].split()[0]
            if "/hs/p/large_stables_outer_3_" not in line:
                continue
            choice = line.split("matches ")[1].split()[0]
            origin = tuple(int(v[1:] or 0) for v in line.split("positioned ")[1].split()[:3])
            piece = commands(line.split("/fast/")[1])
            load = next(c for c in piece if "/hs/pb/" in c)
            name = load.split(":fast/")[1].split('"')[0]
            data = nbtlib.load(BUILDER / f"structures/fast/{name}.nbt")
            cells = placed(shifted(load, origin))
            pool = {}
            for (pos, block), entry in zip(cells, data["blocks"]):
                if block == "minecraft:lava":
                    level = int(data["palette"][entry["state"]]["Properties"]["level"])
                    if 0 < level < 8:
                        pool[pos] = f"lava[level={level}]"
            xs, ys, zs = zip(*pool)
            for (x, y, z), block in cells:
                if (block == "minecraft:air" and min(xs) <= x <= max(xs) and y in ys
                        and min(zs) - 1 <= z <= max(zs) + 1):
                    pool[x, y, z] = "air"
            expected[slot, choice] = pool

        actual = {}
        for line in commands("hs/reset_lava"):
            if "/hs/pool_" not in line:
                continue
            guard, call = line.split(" positioned ")
            _, _, _, slot, _, _, choice = guard.split()
            pos, name = call.split(" run function bastionbuilder:internal/fast/")
            origin = tuple(int(v[1:] or 0) for v in pos.split())
            pool = {}
            for cmd in commands(name):
                _, x, y, z, block = shifted(cmd, origin).split()
                pool[tuple(int(v[1:] or 0) for v in (x, y, z))] = block
            actual[slot, choice] = pool
        self.assertEqual(actual.keys(), expected.keys())
        for key in expected:
            self.assertEqual(actual[key], expected[key], key)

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
