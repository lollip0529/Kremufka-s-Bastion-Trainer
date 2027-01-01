"""Check the second Nether arena against the builder's actual state and templates."""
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
                    for guard in ("unless", "if"):
                        prefix = (f"execute if score #spawn_pick kbt.settings matches {choice} {guard} "
                                  "score #arena_pad kbt.settings matches 1 run tp @a[tag=kbt.start_player] ")
                        target, = [line[len(prefix):] for line in lines if line.startswith(prefix)]
                        targets.append(tuple(map(float, target.split())))
                    x, y, z = targets[0]
                    self.assertEqual(targets[1], (x + 1024, y, z))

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

    def test_barter_tags_are_limited_to_the_two_arenas(self):
        loot = json.loads((DATA / "minecraft/loot_tables/gameplay/piglin_bartering.json").read_text())
        self.assertCountEqual([f["function"] for f in loot["functions"]], ["minecraft:set_nbt", "minecraft:copy_nbt"])
        for fn in loot["functions"]:
            self.assertEqual(fn["conditions"], [{"condition": "minecraft:reference", "name": "kbt:arena_barter"}])
        match = json.loads((DATA / "kbt/predicates/arena_barter.json").read_text())
        self.assertEqual(match["condition"], "minecraft:alternative")
        self.assertEqual(len(match["terms"]), 2)
        for offset, term in zip((0, 1024), match["terms"]):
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
        for line in commands("pad/swap"):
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

    def test_chunks_match_forced_region(self):
        probes = [line.split("if blocks ")[1].split() for line in commands("pad/probe") if "if blocks " in line]
        for center in (1000, 2024):
            chunks = {(x // 16, z // 16) for x in range(center - 64, center + 64) for z in range(936, 1064)}
            self.assertCountEqual(chunks, [((center - 64 + relative(p[0])) // 16, int(p[2]) // 16) for p in probes])
            self.assertEqual(center % 16, 1000 % 16)

    def test_claim_checks_every_tile_including_roof(self):
        claim = commands("pad/claim")
        checks = [tuple(map(int, line.split()[3:12])) for line in claim if line.startswith("execute if blocks ")]
        self.assertEqual(checks[:3], [
            (1960, 129, 936, 1974, 129, 936, 1961, 129, 936),
            (1960, 129, 936, 1975, 129, 950, 1960, 129, 937),
            (1960, 129, 936, 1975, 254, 951, 1960, 130, 936),
        ])
        tiles = list(product(range(1960, 2088, 16), range(936, 1064, 16)))
        self.assertCountEqual(checks[3:], [(1960, 129, 936, 1975, 255, 951, x, 129, z) for x, z in tiles[1:]])
        self.assertCountEqual([tuple(map(int, line.split()[9:12])) for line in commands("pad/check_roof")
                               if "unless blocks" in line], [(x, 128, z) for x, z in tiles])
        self.assertTrue(any("unless blocks 1960 128 936 2087 128 1063 1960 129 936 all" in line for line in claim))
        own = next(line for line in claim if line.endswith("set #pad_owned kbt.settings 1"))
        self.assertIn(f"matches {len(checks) + 1} unless entity @e[x=1960,y=128,z=936,dx=127,dy=127,dz=127]", own)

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
