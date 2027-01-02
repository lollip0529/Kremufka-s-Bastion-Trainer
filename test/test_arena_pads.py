"""Check the Nether arenas against the builder's actual state and templates."""
from functools import lru_cache
from hashlib import sha256
from itertools import product
from pathlib import Path
import json
import re
import unittest

import nbtlib


DATA = Path(__file__).resolve().parents[1] / "KBT/data"
BUILDER = DATA / "bastionbuilder/functions/internal"
OFFSETS = (0, 1024, 512)


def commands(name):
    return (DATA / f"kbt/functions/arena/{name}.mcfunction").read_text(encoding="utf-8").splitlines()


def relative(value):
    return int(value.lstrip("~") or 0)


class ArenaPads(unittest.TestCase):
    def test_fixed_spawns_keep_absolute_teleports_and_chunk_offsets(self):
        folder = DATA / "kbt/functions/practice/spawn"
        for name, count in (("bridge", 9), ("treasure", 6), ("housing", 6), ("stables", 7)):
            lines = (folder / f"{name}.mcfunction").read_text().splitlines()
            for choice in range(1, count + 1):
                with self.subTest(name=name, choice=choice):
                    targets = []
                    for guard, pad in (("unless", "1..2"), ("if", "1"), ("if", "2")):
                        prefix = (f"execute if score #spawn_pick kbt.settings matches {choice} {guard} "
                                  f"score #arena_pad kbt.settings matches {pad} run tp @a[tag=kbt.start_player] ")
                        target, = [line[len(prefix):] for line in lines if line.startswith(prefix)]
                        targets.append(tuple(map(float, target.split())))
                    x, y, z = targets[0]
                    self.assertEqual(targets, [(x + offset, y, z) for offset in OFFSETS])

    def test_fortress_marker_shares_the_spawner_ticket(self):
        room = nbtlib.load(DATA / "kbt/structures/fortpie.nbt")
        cells = set()
        for block in room["blocks"]:
            if room["palette"][block["state"]]["Name"] == "minecraft:spawner":
                x, _, z = map(int, block["pos"])
                cells.add((x, z))
        self.assertEqual(len(cells), 1)
        folder = DATA / "kbt/functions/fortpie"
        x, z = next(iter(cells))
        self.assertIn(f"tp @s ~{x} ~ ~{z} 0 0", (folder / "hold.mcfunction").read_text().splitlines())
        for name, verb in (("hold", "add"), ("clear_here", "remove")):
            lines = (folder / f"{name}.mcfunction").read_text().splitlines()
            tickets = [tuple(map(relative, line.split(f"forceload {verb} ")[1].split()))
                       for line in lines if f"forceload {verb} " in line]
            self.assertCountEqual(tickets, cells)

    def test_fortress_preload_covers_neighbors_and_respects_existing_tickets(self):
        room = nbtlib.load(DATA / "kbt/structures/fortpie.nbt")
        width, _, depth = map(int, room["size"])
        folder = DATA / "kbt/functions/fortpie"
        self.assertIn("run function kbt:fortpie/prime_room", (folder / "hold.mcfunction").read_text())
        source = (folder / "prime_room.mcfunction").read_text().splitlines()
        lines = [s for s in source if s and not s.startswith("#")]
        points = []
        for i in range(0, len(lines), 2):
            add, remove = lines[i:i + 2]
            prefix = "execute store success score #fort_edge kbt.settings run forceload add "
            self.assertTrue(add.startswith(prefix))
            pos = add[len(prefix):]
            self.assertEqual(remove, "execute if score #fort_edge kbt.settings matches 1 run forceload remove " + pos)
            points.append(tuple(map(relative, pos.split())))
        for x, z in product(range(16), repeat=2):
            touched = {((x + dx) // 16, (z + dz) // 16) for dx, dz in points}
            expected = {(i // 16, j // 16) for i in range(x - 1, x + width + 1)
                        for j in range(z - 1, z + depth + 1)}
            self.assertEqual(touched, expected, (x, z))

    def test_fortress_cleanup_covers_the_room_and_stops_at_the_edge(self):
        room = nbtlib.load(DATA / "kbt/structures/fortpie.nbt")
        self.assertEqual(tuple(room["size"]), (7, 6, 8))
        source = DATA / "kbt/functions/fortpie/refill_room.mcfunction"
        sides = {}
        for line in source.read_text().splitlines():
            if "netherrack" not in line:
                continue
            ranges = re.findall(r"#fort_([xz]) kbt.settings matches (\S+)", line)
            width, height, depth = [relative(value) + 1 for value in line.split("run fill ")[1].split()[3:6]]
            self.assertEqual(height, 6)
            self.assertNotIn(tuple(ranges), sides)
            sides[tuple(ranges)] = width, depth
        self.assertEqual(sides.pop((("x", "..1057"), ("z", "..1056"))), (7, 8))
        for x in range(1058, 1064):
            self.assertEqual(sides.pop((("x", str(x)),)), (1064 - x, 8))
        for z in range(1057, 1064):
            self.assertEqual(sides.pop((("z", str(z)),)), (7, 1064 - z))
        self.assertFalse(sides)

    def test_barter_tags_are_limited_to_the_arenas(self):
        loot = json.loads((DATA / "minecraft/loot_tables/gameplay/piglin_bartering.json").read_text())
        self.assertCountEqual([f["function"] for f in loot["functions"]], ["minecraft:set_nbt", "minecraft:copy_nbt"])
        for fn in loot["functions"]:
            self.assertEqual(fn["conditions"], [{"condition": "minecraft:reference", "name": "kbt:arena_barter"}])
        match = json.loads((DATA / "kbt/predicates/arena_barter.json").read_text())
        self.assertEqual(match["condition"], "minecraft:alternative")
        self.assertEqual(len(match["terms"]), len(OFFSETS))
        for offset, term in zip(OFFSETS, match["terms"]):
            self.assertEqual(term["entity"], "this")
            self.assertEqual(term["predicate"]["type"], "minecraft:piglin")
            location = term["predicate"]["location"]
            self.assertEqual(location["dimension"], "minecraft:the_nether")
            self.assertEqual(location["position"], {
                "x": {"min": 936 + offset, "max": 1063.999 + offset},
                "y": {"min": 128, "max": 255.999}, "z": {"min": 936, "max": 1063.999},
            })

    def test_swap_preserves_each_slot_and_overlay_once(self):
        parked = {}
        buried = commands("pad/swap_buried")
        self.assertEqual(commands("pad/swap_lava"), [s.replace("kbt.parked", "kbt.lavapark") for s in buried])
        for line in buried:
            if " >< " in line:
                name, objective, _, other, dest = line.split()[3:]
                self.assertEqual((other, dest), (name, "kbt.parked"))
                self.assertNotIn(name, parked)
                parked[name] = objective
        for line in commands("reset_last_slots"):
            if line.startswith("scoreboard players set "):
                self.assertEqual(parked[line.split()[3]], "kbt.settings")
        for name in ("#arena_built_type", "#arena_built_floor", "#arena_built_shift", "#open_dirty_type",
                     "#arena_buried_dirty", "#arena_blocks_dirty", "#open_kit_only",
                     "#buried_refill", "#buried_outside"):
            self.assertEqual(parked[name], "kbt.settings")
        saves = re.compile(r"operation (#\w+) bastion\.temp = #bb_ov_rng bastion\.temp")
        seeds = set()
        for path in BUILDER.rglob("*.mcfunction"):
            seeds.update(saves.findall(path.read_text(encoding="utf-8")))
        self.assertTrue(seeds)
        for name in seeds:
            self.assertEqual(parked[name], "bastion.temp")

    def test_every_transition_leaves_the_other_arenas_intact(self):
        slots = [0, 1, 2]
        calls = [line.split() for line in commands("pad/swap") if "/swap_" in line]
        self.assertEqual(len(calls), 4)
        for wanted in (1, 2, 0, 2, 1, 0):
            scores = {"#arena_pad": slots[0], "#pad_wanted": wanted}
            for fields in calls:
                self.assertEqual(fields[:3], ["execute", "if", "score"])
                self.assertEqual(fields[4:6], ["kbt.settings", "matches"])
                if scores[fields[3]] == int(fields[6]):
                    ix = {"kbt:arena/pad/swap_buried": 1, "kbt:arena/pad/swap_lava": 2}[fields[-1]]
                    slots[0], slots[ix] = slots[ix], slots[0]
            expected = [0, 1, 2]
            expected[0], expected[wanted] = expected[wanted], 0
            self.assertEqual(slots, expected)

    def test_chunks_match_forced_region(self):
        probes = [line.split("if blocks ")[1].split() for line in commands("pad/probe") if "if blocks " in line]
        for offset in OFFSETS:
            center = 1000 + offset
            chunks = {(x // 16, z // 16) for x in range(center - 64, center + 64) for z in range(936, 1064)}
            self.assertCountEqual(chunks, [((center - 64 + relative(p[0])) // 16, int(p[2]) // 16) for p in probes])
            self.assertEqual(center % 16, 1000 % 16)

    def test_failed_claim_only_unloads_the_chunks_it_added(self):
        capture = commands("pad/tickets/capture")
        release = commands("pad/tickets/release")
        column = commands("pad/tickets/column")
        chunk = commands("pad/tickets/chunk")
        self.assertEqual(capture[-2:], release[-3:-1])
        nx = int(capture[-2].split()[-1])
        nz = int(column[0].split()[-1])
        steps = [tuple(map(relative, row.split(" positioned ")[1].split()[:3]))
                 for row in (column[-1], chunk[-1])]
        self.assertEqual(steps, [(16, 0, 0), (0, 0, 16)])
        self.assertTrue(any("mask[-1] byte 1 run forceload query ~ ~" in line for line in chunk))
        self.assertTrue(any("score #pad_held kbt.settings run data get storage kbt:pad mask[0]" in line
                            for line in chunk))
        remove, = [line for line in chunk if "forceload remove" in line]
        self.assertIn("if score #pad_held kbt.settings matches 0 run forceload remove ~ ~", remove)
        for path, name in (("pad", "buried"), ("pad/lava", "lava")):
            reserve = commands(path + "/reserve")
            rectangle, = [line.split("forceload add ")[1] for line in reserve if "forceload add" in line]
            x, z, x2, z2 = map(int, rectangle.split())
            self.assertIn(f"positioned {x} 128 {z} run function kbt:arena/pad/tickets/capture", reserve[0])
            self.assertEqual({(x // 16 + i, z // 16 + j) for i, j in product(range(nx), range(nz))},
                             set(product(range(x // 16, x2 // 16 + 1), range(z // 16, z2 // 16 + 1))))
            fallback, = [s for s in commands(path + "/claim") if s.endswith("tickets/release")]
            self.assertIn(f"if data storage kbt:pad {name} positioned {x} 128 {z}", fallback)
            self.assertIn("unless score", fallback)

    def test_bucket_use_repairs_flowing_lava_before_reuse(self):
        for path in ("reset_for_gen", "pad/swap", "buried/prepare"):
            lines = commands(path)
            scoop = lines.index("execute if entity @a[scores={kbt.use_bucket=1..}] run function kbt:arena/mark_bucket")
            self.assertLess(scoop, lines.index("scoreboard players set @a kbt.use_bucket 0"))
        self.assertIn("execute if score #arena_built_floor kbt.settings matches 1 run scoreboard players set "
                      "#arena_floor_dirty kbt.settings 1", commands("mark_bucket"))
        lava, = [line for line in commands("floor") if line.endswith("floor_lava")]
        self.assertIn("unless score #arena_floor_dirty kbt.settings matches 0", lava)
        flow, = [line for line in commands("floor_lava_relative") if line.endswith("lava[level=0]")]
        self.assertIn("unless score #arena_floor_dirty kbt.settings matches -1", flow)

    def test_claim_checks_every_tile_including_roof(self):
        body = commands("pad/check_body")
        checks = [tuple(map(relative, line.split()[3:12])) for line in body if line.startswith("execute if blocks ")]
        self.assertEqual(checks[:3], [
            (0, 129, 936, 14, 129, 936, 1, 129, 936),
            (0, 129, 936, 15, 129, 950, 0, 129, 937),
            (0, 129, 936, 15, 254, 951, 0, 130, 936),
        ])
        tiles = list(product(range(0, 128, 16), range(936, 1064, 16)))
        self.assertCountEqual(checks[3:], [(0, 129, 936, 15, 255, 951, x, 129, z) for x, z in tiles[1:]])
        self.assertCountEqual([tuple(map(relative, line.split()[9:12])) for line in commands("pad/check_roof")
                               if "unless blocks" in line], [(x, 128, z) for x, z in tiles])
        for line in body + commands("pad/check_roof"):
            if " blocks " in line:
                self.assertTrue(all(line.split()[i].startswith("~") for i in (3, 6, 9)))
        for path, x, key in (("pad", 1960, "pad"), ("pad/lava", 1448, "lava")):
            claim = commands(path + "/claim")
            own = next(line for line in claim if line.endswith(f"set #{key}_owned kbt.settings 1"))
            self.assertIn(f"matches {len(checks) + 1} unless entity @e[x={x},y=128,z=936,dx=127,dy=127,dz=127]", own)
            self.assertTrue(any(f"positioned {x} 129 936" in line for line in claim))
        self.assertTrue(any("unless blocks 1960 128 936 2087 128 1063 1960 129 936 all" in line
                            for line in commands("pad/claim")))

    def test_lava_claim_requires_every_source_and_the_rim(self):
        check = commands("pad/lava/check_floor")
        self.assertIn("execute unless block 1449 128 937 minecraft:lava[level=0] run scoreboard players set "
                      "#pad_ok kbt.settings 0", check)
        self.assertTrue(any("if block 1448 128 936 minecraft:netherrack" in line
                            for line in commands("pad/lava/check")))
        known = {(1448, 936): "rock", (1449, 937): "lava"}
        for line in check:
            if "unless blocks" not in line:
                continue
            self.assertTrue(line.endswith("all run scoreboard players set #pad_ok kbt.settings 0"))
            x, y, z, x2, y2, z2, dx, dy, dz = map(int, line.split()[3:12])
            self.assertEqual((y, y2, dy), (128, 128, 128))
            for i, j in product(range(x, x2 + 1), range(z, z2 + 1)):
                dest = (dx + i - x, dz + j - z)
                self.assertEqual(known.setdefault(dest, known[i, j]), known[i, j])
        self.assertEqual(known, {(x, z): "lava" if 1448 < x < 1575 and 936 < z < 1063 else "rock"
                                 for x, z in product(range(1448, 1576), range(936, 1064))})

    def test_housing_matches_original_buried_template(self):
        folder = BUILDER / "fast/un"
        cells = bytearray(46 * 24 * 46)

        def offset(x, y, z):
            self.assertTrue(0 <= x < 46 and 0 <= y < 24 and 0 <= z < 46)
            return (x * 24 + y) * 46 + z

        def restored(name):
            written = set()
            for line in (folder / f"{name}.mcfunction").read_text().splitlines():
                conditional = line.startswith("execute if score #bb_buried_same ")
                if conditional:
                    line = line.split(" run ", 1)[1]
                if line.startswith("fill "):
                    args = line.split()
                    lo, hi, block = args[1:4], args[4:7], args[7]
                    self.assertEqual(args[8:], ["replace", "#kbt:arena/not_" + block])
                elif "run setblock " in line:
                    args = line.split()
                    lo, hi, block = args[3:6], args[9:12], args[6]
                    self.assertEqual(lo, hi)
                    self.assertEqual(args[-1], block)
                else:
                    continue
                self.assertEqual(block == "netherrack", conditional or name == "buried_shell")
                value = {"netherrack": 1, "air": 2}[block]
                for xyz in product(*(range(relative(a), relative(b) + 1) for a, b in zip(lo, hi))):
                    pos = offset(*xyz)
                    self.assertIn(cells[pos], (0, value))
                    self.assertNotIn(pos, written)
                    written.add(pos)
                    cells[pos] = value
            return written

        @lru_cache(None)
        def piece(name):
            lines = (folder / f"p/{name}.mcfunction").read_text().splitlines()
            load, = [line for line in lines if "/pb/" in line]
            self.assertIn(f'name:"bastionbuilder:fast/un/pb/{name}"', load)
            self.assertNotIn("integrity:", load)
            base = list(map(relative, load.split("setblock ")[1].split()[:3]))
            for axis, number in re.findall(r"pos([XYZ]):(-?\d+)", load):
                base["XYZ".index(axis)] += int(number)
            template = nbtlib.load(DATA / f"bastionbuilder/structures/fast/un/pb/{name}.nbt")
            self.assertNotIn("minecraft:structure_void", [entry["Name"] for entry in template["palette"]])
            return [tuple(a + int(b) for a, b in zip(base, block["pos"])) for block in template["blocks"]]

        common = restored("buried_base") | restored("buried_shell")
        dispatch = (folder / "buried_base.mcfunction").read_text().splitlines()
        plans = []
        for i in range(100):
            self.assertIn(f"execute if score units_lower bastion.temp matches {i+1} run function "
                          f"bastionbuilder:internal/fast/un/reset/{i}", dispatch)
            plan = restored(f"reset/{i}")
            self.assertTrue(common.isdisjoint(plan))
            plans.append(plan)
        dynamic = set.union(*plans)
        for i, plan in enumerate(plans):
            missing = dynamic - plan
            for line in (folder / f"l_{i}.mcfunction").read_text().splitlines():
                coords, name = line.split(" run function bastionbuilder:internal/fast/un/p/")
                x, y, z = map(relative, coords.split()[2:])
                for a, b, c in piece(name):
                    missing.discard(offset(x + a, y + b, z + c))
            self.assertFalse(missing, f"uncovered Housing cells in layout {i}")
        self.assertEqual(len(cells) - cells.count(0), 39309)
        self.assertEqual(sha256(cells).hexdigest(), "c402a64558e1f2a8124ab529307cbc97b5988096a28a14317d97c664333ab79c")
