"""Check the exact cells, updates and chest order used by route snapshots."""
import gzip
import math
import re
import unittest
from itertools import product
from pathlib import Path

import numpy as np

if __package__:
    from .test_buried_slots import INTERNAL, placed
else:
    from test_buried_slots import INTERNAL, placed


PACK = Path(__file__).resolve().parents[1] / "KBT/data/kbt"
FUNCTIONS = PACK / "functions"
ROUTE = FUNCTIONS / "routes/practice"
JOB = ROUTE / "job"
HEIGHTS = (1, 32, 64, 80)


def commands(path):
    return [line for line in path.with_suffix(".mcfunction").read_text(encoding="utf-8").splitlines()
            if line and not line.startswith("#")]


def xyz(text, origin=(0, 0, 0)):
    return tuple(n + int(v[1:] or 0) if v.startswith("~") else int(v)
                 for v, n in zip(text.split(), origin))


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def box(start, end):
    return product(*(range(a, b + 1) for a, b in zip(start, end)))


def compared(line, y):
    # Each "if blocks ... all" equates pairs. A single connected component proves uniformity.
    parent = {}

    def root(p):
        while parent.setdefault(p, p) != p:
            parent[p] = parent[parent[p]]
            p = parent[p]
        return p

    for test in re.findall(r"if blocks ([~\d -]+) all", line):
        words = test.split()
        a, b, c = [xyz(" ".join(words[i:i + 3]), (0, y, 0)) for i in (0, 3, 6)]
        delta = tuple(t - s for s, t in zip(a, c))
        for p in box(a, b):
            parent[root(p)] = root(add(p, delta))
    return set(parent), {root(p) for p in parent}


class RouteLookup(unittest.TestCase):
    def test_read_only_scan_visits_the_same_indices_in_order(self):
        catalog = FUNCTIONS / "routes/creator/catalog"
        entry = commands(catalog / "scan_begin")
        self.assertIn("scoreboard players set #rc_scan_size kbt.settings -1", entry)
        self.assertIn("execute if score #rc_catalog_op kbt.settings matches 0 store result score "
                      "#rc_scan_size kbt.settings run execute if data storage kbt:routes records[]", entry)
        limit = int(re.search(r"matches 1\.\.(\d+) run function kbt:routes/creator/catalog/read$", entry[-2])[1])
        self.assertIn(f"unless score #rc_scan_size kbt.settings matches 0..{limit} "
                      "run function kbt:routes/creator/catalog/scan_all", entry[-1])
        rows = commands(catalog / "read")
        self.assertEqual(len(rows), 3 * limit)
        for i in range(limit):
            test, fetch, match = rows[3*i:3*i+3]
            size = f"execute if score #rc_scan_size kbt.settings matches {i+1}.. "
            hit = size + "if score #rc_record_id kbt.settings = #rc_target kbt.settings run "
            self.assertEqual(test, size + "store result score #rc_record_id kbt.settings run "
                             f"data get storage kbt:routes records[{i}].id")
            self.assertEqual(fetch, hit + "data modify storage kbt:route_runtime catalog_record "
                             f"set from storage kbt:routes records[{i}]")
            self.assertEqual(match, hit + "function kbt:routes/creator/catalog/match")

    def test_drafts_check_the_current_candidate_before_using_the_legacy_row(self):
        gate = "function kbt:routes/practice/validate/snapshot_row"
        for name in ("validate/start", "check_layout"):
            lines = commands(ROUTE / name)
            first = next(i for i, line in enumerate(lines) if "#rp_v1_row" in line)
            self.assertLess(lines.index(gate), first)
        rules = commands(ROUTE / "validate/snapshot_row")
        self.assertEqual(rules[0], "scoreboard players set #rp_v1_row kbt.settings 0")
        self.assertTrue(rules[1].endswith("run data get storage kbt:route_practice candidate.id"))
        slots = {}
        for line in rules[2:]:
            self.assertIn("#rp_request kbt.settings matches 2 ", line)
            self.assertIn("snapshot_z:201536.0d", line)
            self.assertIn("ready:1b", line)
            first, last = map(int, re.search(r"if score #rp_row_id kbt.settings matches (\d+)\.\.(\d+)", line).groups())
            excluded = set(map(int, re.findall(r"unless score #rp_row_id kbt.settings matches (\d+)", line)))
            if first < 80001:
                self.assertIn("#rc_protected kbt.settings matches 1 ", line)
                self.assertIn("source:0,promoted:1b", line)
            else:
                self.assertIn("source:1", line)
                self.assertIn('mode:"movement"', line)
            for i in set(range(first, last + 1)) - excluded:
                self.assertNotIn(i, slots)
                slots[i] = int(re.search(r"bank:(\d)", line)[1])
        expected = {i: 0 for i in range(1, 29) if i not in (18, 26)}
        expected.update({i: int(i <= 80020) for i in range(80019, 80034)})
        self.assertEqual(slots, expected)


class SnapshotTiles(unittest.TestCase):
    def test_dispatch_covers_all_64_tiles_once(self):
        for mode in ("save", "load"):
            dispatch = commands(JOB / f"{mode}_dispatch")
            self.assertEqual(len(dispatch), 8)
            for row, line in enumerate(dispatch):
                self.assertIn(f"matches {8 * row}..{8 * row + 7} run function kbt:routes/practice/job/{mode}_rows/{row}", line)
                targets = commands(JOB / f"{mode}_rows/{row}")
                self.assertEqual(len(targets), 8)
                for i, target in enumerate(targets, row * 8):
                    self.assertIn(f"matches {i} run function kbt:routes/practice/job/tiles/{mode}_{i}", target)

    def test_truncated_clones_retain_a_matching_boundary_and_a_full_fallback(self):
        pads = (("unless", "1..2", 936), ("if", "1", 1960), ("if", "2", 1448))
        for i in range(64):
            dx, dz = 16 * (i // 8), 16 * (i % 8)
            z = 936 + dz
            save = commands(JOB / f"tiles/save_{i}")
            self.assertEqual(save[0], "scoreboard players set #rp_keep kbt.settings 128")
            for condition, pad, base in pads:
                x = base + dx
                prefix = f"execute {condition} score #rp_save_pad kbt.settings matches {pad} "
                probes = [s for s in save if s.startswith(prefix) and s.endswith("/save_height")]
                self.assertEqual(len(probes), 2)
                for probe, block in zip(probes, ("air", "netherrack")):
                    self.assertIn(f"if block {x} 255 {z} minecraft:{block} if block ~{dx} ~127 ~{dz} "
                                  f"minecraft:{block} positioned ~{dx} ~ ~{dz} ", probe)
                clones = [s for s in save if s.startswith(prefix) and " run clone " in s]
                self.assertEqual(len(clones), 5)
                for line, height in zip(clones, (*HEIGHTS, 127)):
                    self.assertIn("unless score #rp_copy kbt.settings matches 1 ", line)
                    self.assertTrue(line.endswith(f"clone {x} 128 {z} {x+15} {128+height} {z+15} ~{dx} ~ ~{dz} replace force"))
                    if height < 127:
                        self.assertIn(f"matches ..{height+1} if blocks {x} {128+height} {z} {x+15} 255 {z+15} "
                                      f"~{dx} ~{height} ~{dz} all store success score #rp_copy ", line)
                    else:
                        self.assertNotIn("if blocks", line)
            load = commands(JOB / f"sections/load_{i}")
            x = 936 + dx
            self.assertIn(f"if block ~{dx} ~1 ~{dz} minecraft:air if block {x} 129 {z} minecraft:air "
                          f"positioned {x} 128 {z} run function kbt:routes/practice/job/check_floor", load[4])
            self.assertIn(f"#rp_floor_air kbt.settings matches 1 if blocks ~{dx} ~1 ~{dz} "
                          f"~{dx+15} ~15 ~{dz+15} {x} 129 {z} all", load[5])
            self.assertTrue(load[5].endswith(f"clone ~{dx} ~ ~{dz} ~{dx+15} ~1 ~{dz+15} {x} 128 {z} replace force"))
            self.assertIn(f"clone ~{dx} ~0 ~{dz} ~{dx+15} ~15 ~{dz+15} {x} 128 {z} replace force", load[6])

    def test_unchanged_regions_and_neighbors_are_proven_uniform(self):
        floor, = commands(JOB / "check_floor")
        points, roots = compared(floor, 128)
        self.assertEqual(len(roots), 1)
        self.assertEqual(points, set(box((-1, 129, -1), (16, 144, 16))))
        heights = commands(JOB / "save_height")
        top = commands(JOB / "save_top")[-1]
        border = commands(JOB / "save_border")
        for i, h in enumerate(HEIGHTS):
            self.assertIn(f"positioned ~ ~{h} ~ run function kbt:routes/practice/job/save_top", heights[2*i])
            self.assertIn(f"#rp_faces kbt.settings matches 4 run scoreboard players set #rp_keep kbt.settings {h+1}",
                          heights[2*i + 1])
            y = 128 + h
            cells, roots = compared(top, y)
            self.assertEqual(len(roots), 1)
            self.assertEqual(cells, set(box((0, y, 0), (15, 255, 15))))
            faces = {}
            for line in border:
                cells, roots = compared(line, y)
                self.assertEqual(len(roots), 1)
                seed = line.split("if block ")[1]
                self.assertIn(xyz(seed, (0, y, 0)), cells)
                faces.setdefault(frozenset(cells), set()).add(seed.split()[3])
            expected = [box((n, y, 0), (n, 255, 15)) for n in (-1, 16)]
            expected.extend(box((0, y, n), (15, 255, n)) for n in (-1, 16))
            self.assertEqual(faces, {frozenset(b): {"minecraft:air", "minecraft:netherrack"} for b in expected})

    def test_buried_shell_complements_structure_tiles(self):
        folder = FUNCTIONS / "savestate/buried"
        cells = np.zeros((128, 128, 128), dtype=np.uint8)
        transfer = commands(folder / "transfer")
        tiles = [s for s in transfer if "structure_block{" in s]
        self.assertEqual(len(tiles), 8)
        for i, line in enumerate(tiles):
            origin = xyz(line.split("setblock ")[1])
            sizes = {k: int(v) for k, v in re.findall(r"((?:pos|size)[XYZ]):(-?\d+)", line)}
            start = add(origin, [sizes["pos" + k] for k in "XYZ"])
            size = [sizes["size" + k] for k in "XYZ"]
            self.assertLessEqual(max(size), 48)
            cells[tuple(slice(n, n + d) for n, d in zip(start, size))] += 1
            self.assertIn("ignoreEntities:0b", line)
            self.assertTrue(transfer[transfer.index(line) + 1].endswith(f"definition.fast[{i}]"))
        self.assertTrue((cells[24:120, :80, 18:114] == 1).all())
        self.assertEqual(cells.sum(), 96 * 80 * 96)
        for line in transfer:
            if line.startswith("setblock "):
                self.assertEqual(cells[xyz(line.split("setblock ")[1])], 0)
        for line in commands(folder / "shell"):
            if " run fill " not in line:
                continue
            words = line.split(" run fill ")[1].split()
            self.assertEqual(words[6], "minecraft:netherrack")
            a, b = xyz(" ".join(words[:3])), xyz(" ".join(words[3:]))
            self.assertLessEqual(math.prod(t - s + 1 for s, t in zip(a, b)), 32768)
            cells[tuple(slice(n, m + 1) for n, m in zip(a, b))] += 1
        self.assertTrue((cells == 1).all())


class ImportedRoutes(unittest.TestCase):
    def test_short_scan_requires_a_complete_trusted_copy(self):
        copy = commands(JOB / "copy")
        reset, enable = [line for line in copy if "run scoreboard players set #rp_v1_scan " in line]
        self.assertIn("matches 0 run scoreboard players set #rp_v1_scan kbt.settings 0", reset)
        self.assertIn("if score #rp_job kbt.settings matches 2 if score #rp_v1_row kbt.settings matches 1", enable)
        self.assertIn("if data storage kbt:routes {v1_chests:1b}", enable)
        self.assertIn("job_record{source:0,promoted:1b", enable)
        increment, = [line for line in copy if "add #rp_indexed_tiles" in line]
        self.assertIn("if score #rp_copy kbt.settings matches 1 "
                      "if score #rp_indexed_tiles kbt.settings = #rp_dispatch kbt.settings "
                      "unless entity @a[gamemode=!spectator]", increment)
        scans = [line for line in commands(ROUTE / "loot/prepare") if "/loot/scan" in line]
        self.assertEqual(len(scans), 2)
        self.assertIn("if score #rp_indexed_tiles kbt.settings matches 64 "
                      "run function kbt:routes/practice/loot/scan_import", scans[0])
        self.assertIn("unless score #rp_indexed_tiles kbt.settings matches 64 "
                      "run function kbt:routes/practice/loot/scan", scans[1])

    def test_only_plain_floor_tiles_are_batched_before_flowing_lava(self):
        for folder in (FUNCTIONS / "imports/content").iterdir():
            dispatch = commands(folder / "dispatch")
            if not any("#rp_indexed_tiles" in line for line in dispatch):
                continue
            self.assertIn("if score #rp_indexed_tiles kbt.settings = #rp_dispatch kbt.settings "
                          "unless entity @a[gamemode=!spectator] run scoreboard players add #rp_indexed_tiles", dispatch[-1])
            batched = set()
            for line in dispatch:
                if "#rp_tile_cost" in line:
                    start, end = map(int, re.search(r"matches (\d+)\.\.(\d+)", line).groups())
                    self.assertTrue(line.endswith("kbt.settings 512"))
                    batched.update(range(start, end + 1))
            floor = set()
            for i in range(64):
                x, z = 936 + 16 * (i // 8), 936 + 16 * (i % 8)
                self.assertTrue(dispatch[i].endswith(f"matches {i} run function kbt:imports/content/{folder.name}/tile_{i}"))
                tile = commands(folder / f"tile_{i}")
                if tile[1:-1] == [f"fill {x} 128 {j} {x+15} 128 {j} minecraft:netherrack replace" for j in range(z, z+16)]:
                    floor.add(i)
                if i in batched:
                    self.assertTrue(tile[0].endswith(f"fill {x} 128 {z} {x+15} 255 {z+15} minecraft:air replace"))
                if any(re.search(r"minecraft:lava\[level=[1-9]", line) for line in tile):
                    self.assertTrue(all(n < i for n in batched))
            self.assertTrue(batched <= floor)
            self.assertTrue(all(n == 63 or n+1 in floor for n in batched))

    def test_chest_list_matches_recursive_scan_for_every_rampart(self):
        points = set()
        for folder in (FUNCTIONS / "imports/content").iterdir():
            if not any("#rp_indexed_tiles" in line for line in commands(folder / "dispatch")):
                continue
            for tile in folder.glob("tile_*.mcfunction"):
                for line in commands(tile):
                    if "chest" in line:
                        self.assertRegex(line, r"^setblock \d+ \d+ \d+ minecraft:(trapped_)?chest\[")
                        points.add(xyz(line.split("setblock ")[1]))
                    if "structure_block{" in line:
                        key = re.search(r'name:"kbt:([^"]+)"', line)[1]
                        self.assertNotIn(b"chest", gzip.decompress((PACK / f"structures/{key}.nbt").read_bytes()))

        local = {}
        for kind, code in (("bridge", "br"), ("housing", "un"), ("stables", "hs")):
            chests = set()
            for tile in (INTERNAL / "fast" / code).glob("ramp_r*_base_full.mcfunction"):
                for line in commands(tile):
                    if "structure_block{" in line:
                        _, blocks = placed(line)
                        chests.update(p for p, b in blocks.items() if b in ("chest", "trapped_chest"))
            self.assertTrue(chests)
            local[kind] = chests

        origins = [xyz(s.split("positioned ")[1]) for s in commands(ROUTE / "ramparts/apply_active")
                   if s.endswith("/ramparts/place")]
        for line in commands(ROUTE / "ramparts/place"):
            words = line.split("positioned ")[1].split()
            # Integer positioned X and Z already refer to block centers.
            anchor = tuple(math.floor(float(w.strip("~")) + offset) for w, offset in zip(words, (0.5, 0, 0.5)))
            for p, origin in product(local[line.split("/")[-1]], origins):
                points.add(add(add(origin, anchor), p))

        columns = [xyz(line.split("positioned ")[1]) for line in commands(ROUTE / "loot/scan") if line.endswith("/probe_0")]
        splits = []
        for i in range(15):
            last = commands(ROUTE / f"loot/probe_{i}")[-1]
            stride = xyz(last.split("positioned ")[1])
            splits.append(next((a, n) for a, n in enumerate(stride) if n))

        def order(p):
            x, y, z = p
            column = (x // 16 * 16, 128, z // 16 * 16)
            return [columns.index(column)] + [(p[axis] - column[axis]) & n for axis, n in splits]

        actual, archived = [], set()
        for line in commands(ROUTE / "loot/scan_import")[1:]:
            point = xyz(line.split("if block ")[1])
            self.assertEqual(point, xyz(line.split("positioned ")[1]))
            self.assertIn("#kbt:route_loot_chests", line)
            if "if score #rp_v1_scan kbt.settings matches 1" in line:
                archived.add(point)
            actual.append(point)
        self.assertEqual(len(archived), 67)
        self.assertTrue(points.isdisjoint(archived))
        self.assertEqual([p for p in actual if p not in archived], sorted(points, key=order))
        self.assertEqual(actual, sorted(points | archived, key=order))


if __name__ == "__main__":
    unittest.main()
