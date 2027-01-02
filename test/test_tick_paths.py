"""Check selector prefilters, sparse savestate dispatch and warp coordinates."""
import json
import math
import operator
import re
import unittest
from itertools import product
from pathlib import Path


KBT = Path(__file__).resolve().parents[1] / "KBT/data/kbt"
PAD_X = (936, 1960, 1448)


def lines(name):
    path = KBT / "functions" / (name + ".mcfunction")
    return path.read_text(encoding="utf-8").splitlines()


def visible_name(component):
    return component["text"] + "".join(map(visible_name, component.get("extra", [])))


def on_pad(name, pad):
    for line in lines(name):
        guard = re.search(r"(if|unless) score #arena_pad kbt.settings matches (\d+)(?:\.\.(\d+))?", line)
        if guard:
            matches = pad is not None and int(guard[2]) <= pad <= int(guard[3] or guard[2])
            if matches != (guard[1] == "if"):
                continue
        yield line


class TickPaths(unittest.TestCase):
    def test_batch_slots_match_single_item_transfers(self):
        original = {}
        for group in ("hotbar", "inv_a", "inv_b", "armor", "next"):
            for line in lines("loadout/restore_" + group):
                match = re.search(r"#lo_slot kbt.settings matches (-?\d+) run loot replace entity @s (\S+) 1 mine", line)
                if match:
                    original[int(match[1])] = match[2]
        bulk = lines("loadout/restore_batch")
        self.assertTrue(any("replace entity @s hotbar.0 27 mine" in line for line in bulk))
        slots = {i: ("hotbar." + str(i) if i < 9 else "inventory." + str(i - 9)) for i in range(27)}
        source = [int(re.search(r"Slot:(-?\d+)b", line)[1]) for line in bulk if "append from" in line]
        for group, targets in (("tail", [f"inventory.{i}" for i in range(18, 27)]),
                               ("equipment", ["weapon.offhand", "armor.feet", "armor.legs", "armor.chest", "armor.head"])):
            commands = lines("loadout/restore_" + group)
            self.assertIn(f"replace entity @s {targets[0]} {len(targets)} mine", commands[-1])
            for line in commands[:-2]:
                slot, mapped = map(int, re.search(r"Slot:(-?\d+)b}\].Slot set value (\d+)b", line).groups())
                self.assertEqual(slot, source.pop(0))
                slots[slot] = targets[mapped]
        self.assertFalse(source)
        self.assertEqual(len(slots), 41)
        self.assertEqual(slots, original)

    def test_gradient_names_match_original_components(self):
        for file in ("ui/gradients/migrate", "ui/gradients/upgrade_palette"):
            for line in lines(file):
                if "nbt={CustomName:" in line:
                    name, component = re.search(r"""name=(.+?),nbt=\{CustomName:'(.+?)'\}""", line).groups()
                    self.assertEqual(json.loads(name), visible_name(json.loads(component)))

    def test_lobby_marker_repairs_stay_active(self):
        upkeep = lines("lobby/maintain_markers")
        viewer_count = upkeep.index("execute store result score #label_viewers kbt.settings if entity @a")
        labels = [line for line in upkeep if "run function kbt:ui/gradients/" in line]
        self.assertEqual(len(labels), 2)
        for line in labels:
            self.assertIn("if score #label_viewers kbt.settings matches 1.. ", line)
            self.assertGreater(upkeep.index(line), viewer_count)
        repairs = [line for line in upkeep if "run function kbt:markers/" in line]
        self.assertEqual(len(repairs), 5)
        self.assertTrue(all("#label_viewers" not in line for line in repairs))
        filters, = [line for line in upkeep if "players remove #label_viewers" in line]
        self.assertIn("@a[gamemode=survival,scores={kbt.gp_timer=1..2,kbt.run=1..2}", filters)
        self.assertLess(viewer_count, upkeep.index(filters))
        self.assertLess(upkeep.index(filters), upkeep.index(labels[0]))

    def test_mining_predicate_covers_reset(self):
        mining = "practice/movement/mining/"
        objectives = {line.split()[3]: line.split()[-1] for line in lines(mining + "init")}
        reset = [line.split()[-1] for line in lines(mining + "reset")]
        predicate = json.loads((KBT / "predicates/mined_since_arm.json").read_text())
        self.assertEqual(predicate["condition"], "minecraft:alternative")
        self.assertCountEqual(reset, objectives.keys())
        self.assertCountEqual(predicate["terms"], [
            {"condition": "minecraft:entity_scores", "entity": "this",
             "scores": {key: {"min": 1, "max": 2147483647}}} for key in reset
        ])
        floor = next(line for line in lines(mining + "record") if "#arena_floor_dirty" in line)
        self.assertEqual(objectives[floor.split()[4]], "minecraft.mined:minecraft.netherrack")

    def test_savestate_labels_dispatch_to_their_own_slot(self):
        labels = json.loads(lines("savestate/labels")[0].split(" set value ")[1])
        slots = []
        handlers = {line.split("kbt:")[-1] for line in lines("savestate/entities")}
        self.assertEqual(len(handlers), 1)
        for line in lines(handlers.pop()):
            if "run function kbt:savestate/entities_buckets/" not in line:
                continue
            self.assertIn(f"matches {len(slots) + 1}..", line)
            for command in lines(line.split("kbt:")[-1]):
                i = len(slots)
                self.assertIn(f"matches {i + 1}..", command)
                self.assertIn(f"tag={labels[i]},limit=1]", command)
                path = command.split("kbt:")[-1]
                self.assertEqual(path, f"savestate/entities/{i}")
                slot = "\n".join(lines(path))
                self.assertIn(f"draft.entities[{i}]", slot)
                self.assertIn(f"current.entities[{i}]", slot)
                self.assertIn(f"tag={labels[i]},tag=!kbt.ss_keep", slot)
                slots.append(labels[i])
        self.assertEqual(slots, labels)
        self.assertEqual(len(set(slots)), len(labels))

    def test_only_active_arena_is_selected(self):
        paths = {
            "debug/apply": 2, "debug/glow/update": 3, "debug/gold/count": 1,
            "debug/info/barter_scan": 2, "debug/info/refresh": 1, "debug/initialize": 2,
            "fake_warp/start_ready": 1, "fake_warp/replay_ready": 1,
            "savestate/input": 1, "savestate/clear_restore_drops": 1,
            "savestate/save_check": 1, "savestate/save_ready": 1, "savestate/restore": 1,
        }
        for pad in (None, 0, 1, 2):
            x = PAD_X[pad or 0]
            for path, count in paths.items():
                with self.subTest(pad=pad, path=path):
                    selectors = [int(m) for line in on_pad(path, pad) for m in
                                 re.findall(r"\bx=(\d+),y=128,z=936,dx=127,dy=127,dz=127", line)]
                    self.assertEqual(selectors, [x] * count)
            for path in ("savestate/entities", "savestate/recover_entities",
                         "savestate/save_ready", "savestate/restore"):
                origins = [line.split(" positioned ")[1].split(" run ")[0]
                           for line in on_pad(path, pad) if " positioned " in line]
                self.assertEqual(origins, [f"{x} 128 936 align xyz"], (pad, path))

    def test_savestate_pad_round_trip(self):
        restore = lines("savestate/restore")
        for pad, x in enumerate(PAD_X):
            capture = list(on_pad("savestate/save_ready", pad))
            saved = [line.split("draft.pad ")[1] for line in capture if "draft.pad " in line]
            self.assertEqual(saved, ["byte 1 run scoreboard players get #arena_pad kbt.settings"] if pad else [])
            targets = [int(line.split()[-1]) for line in restore if "set #pad_wanted" in line
                       and ("current{pad:" not in line or f"current{{pad:{pad}b}}" in line)]
            self.assertEqual(targets[-1], pad)
            core = [int(m) for line in capture for m in
                    re.findall(r"\bx=(\d+),y=128,z=960,dx=95,dy=79,dz=95", line)]
            self.assertEqual(core, [] if pad == 1 else [x + 24])

    def test_warp_routes_nodes_through_one_end_region(self):
        start = lines("fake_warp/start_ready")
        self.assertEqual([line for line in start if "forceload add " in line],
                         ["execute in minecraft:the_end run forceload add 936 936 1063 1063"])
        for pad in (None, 0, 1, 2):
            x = PAD_X[pad or 0]
            active = list(on_pad("fake_warp/start_ready", pad))
            self.assertEqual([int(line.split()[-1]) for line in active if "set #fw_min_x " in line][-1], x)
            for path, origin in (("fake_warp/check_ready", 936), ("savestate/input", x)):
                probes = [line.split("run function kbt:")[1] for line in on_pad(path, pad)
                          if line.endswith("/check_chunks")]
                self.assertEqual(len(probes), 1)
                self.assertIn(f"positioned {origin} 128 936", lines(probes[0])[0])
            for dimension, paths, delta in (
                    ("end", ("root", "candidate", "work_loop"), 936 - x),
                    ("nether", ("select_node", "search_partial", "backtrack"), x - 936)):
                for path in paths:
                    marker = " in minecraft:the_" + dimension
                    suffix, = [line.split(marker)[1].split(" run ")[0]
                               for line in on_pad("fake_warp/" + path, pad) if marker in line]
                    self.assertEqual(suffix, f" positioned ~{delta} ~ ~" if delta else "", (path, pad))
            self.assertTrue(all(" at @s as @e[" in line for line in on_pad("fake_warp/backtrack", pad)))

    def test_warp_anchors_fit_signed_scores_on_all_pads(self):
        boxes = [[x, 936, x + 127, 1063] for x in PAD_X]
        save = lines("fake_warp/save_anchor")
        hold = lines("fake_warp/hold")
        for i, axis in enumerate("xyz"):
            scale = int(next(l.split()[-1] for l in save if f"current.pos[{i}]" in l and f"kbt.fw_{axis}" in l))
            reset = next(l for l in hold if f"patch.Pos[{i}]" in l and l.endswith("kbt.fw_" + axis))
            inverse = float(reset.split(" double ")[1].split()[0])
            for x, z, x2, z2 in boxes:
                for edge in ((x, 128, z), (x2 + 0.999999, 255.999999, z2 + 0.999999)):
                    n = math.floor(edge[i] * scale)
                    self.assertLess(n, 2**31)
                    self.assertAlmostEqual(n * inverse, edge[i], delta=0.0000011)

    def test_replay_preserves_milliblock_tolerance(self):
        origins = lines("fake_warp/replay_next")
        positions = lines("fake_warp/replay_position")
        match = lines("fake_warp/replay_match")[0]
        tests = re.findall(r"if score @s (kbt\.fw_\w) ([<>]=) (#\w+)", match)
        compare = {"<=": operator.le, ">=": operator.ge}
        for x in PAD_X:
            origin = (x + 64.5, 146.2, 973.125)
            scores = {}
            for line in origins:
                if ".origin[" in line:
                    index = int(line.split(".origin[")[1][0])
                    scores[line.split()[4]] = math.floor(origin[index] * int(line.split()[-1]))
                elif line.startswith("scoreboard players operation"):
                    words = line.split()
                    scores[words[3]] = scores[words[6]]
                elif line.startswith(("scoreboard players add", "scoreboard players remove")):
                    words = line.split()
                    scores[words[3]] += int(words[-1]) * (1 if words[2] == "add" else -1)
            for delta in product((-0.201, -0.2, 0, 0.2, 0.201), repeat=3):
                pos = [x + d for x, d in zip(origin, delta)]
                mob = {}
                for line in positions:
                    if " pos[" in line:
                        index = int(line.split(" pos[")[1][0])
                        mob[line.split()[5]] = math.floor(pos[index] * int(line.split()[-1]))
                got = all(compare[op](mob[key], scores[b]) for key, op, b in tests)
                expected = all(abs(math.floor(x * 1000) - math.floor(y * 1000)) <= 200
                               for x, y in zip(origin, pos))
                self.assertEqual(got, expected, (origin, delta))


if __name__ == "__main__":
    unittest.main()
