"""Check the real templates used for clean buried slot changes and repeats."""
import itertools
import re
import unittest
from pathlib import Path

import nbtlib


BUILDER = Path(__file__).resolve().parents[1] / "KBT/data/bastionbuilder"
INTERNAL = BUILDER / "functions/internal"
SLOTS = {
    "br/ramp": ("bridge/ramparts/rampart_{}/rot_0", ["r0", "r1"]),
    "br/leg": ("bridge/legs/leg_{}/rot_0", ["l0", "l1"]),
    "hs/ramp": ("hoglin_stable/ramparts/ramparts_{}/rot_0", ["r1", "r2", "r3"]),
    "hs/sw": ("hoglin_stable/walls/side_wall_{}/rot_270", ["sw0", "sw1"]),
    "un/ramp": ("units/ramparts/ramparts_{}/rot_0", ["r0", "r1", "r2"]),
}


def lines(name):
    return (INTERNAL / (name + ".mcfunction")).read_text(encoding="utf-8").splitlines()


def reroll(name):
    for line in lines(name):
        if line.endswith(("_roll", "_restore")):
            yield from lines(line.split("bastionbuilder:internal/")[1])
        else:
            yield line


def xyz(words):
    return tuple(int(v.lstrip("~") or 0) for v in words)


def above(pos):
    x, y, z = pos
    return x, y + 1, z


def placed(line):
    anchor = xyz(line.split("setblock ")[1].split()[:3])
    offset = dict(re.findall(r"pos([XYZ]):(-?\d+)", line))
    origin = [n + int(offset.get(axis, 0)) for axis, n in zip("XYZ", anchor)]
    name = re.search(r'name:"bastionbuilder:([^"]+)"', line)[1]
    doc = nbtlib.load(BUILDER / "structures" / (name + ".nbt"))
    palette = [str(s["Name"]).split(":")[1] for s in doc["palette"]]
    cells = {tuple(n + int(x) for n, x in zip(origin, cell["pos"])): palette[cell["state"]]
             for cell in doc["blocks"]}
    return anchor, cells


class BuriedSlots(unittest.TestCase):
    def test_overlay_seeds(self):
        step = lines("fast/seed_sb")[:-1]
        rng = lines("fast/slot_seeds")
        for score in ("#bb_slot_rng", "#bb_slot_air"):
            self.assertEqual([line.replace("#bb_ov_rng", score) for line in step],
                             [line for line in rng if line.startswith("scoreboard players operation " + score + " bastion.temp *") or
                              line.startswith("scoreboard players add " + score + " ") or
                              line.startswith("execute if score " + score + " bastion.temp matches")])
        self.assertIn("scoreboard players operation #bb_slot_air bastion.temp = #bb_slot_rng bastion.temp", rng)
        self.assertIn("#bb_ov_rng bastion.temp = #bb_slot_air bastion.temp", rng[-1])

    def test_resets(self):
        for group, (path, names) in SLOTS.items():
            builder, slot = group.split("/")
            pieces = {}
            for name in names:
                with self.subTest(group=group, slot=name):
                    entry = list(reroll("place/" + path.format(name[-1])))
                    base = f"fast/{builder}/{slot}_{name}_base_"
                    full = lines(base + "full")
                    clean = list(reroll(base + "clean"))
                    base_anchor, blocks = placed(next(l for l in full if l.endswith('_b"}')))
                    self.assertTrue({base_anchor, above(base_anchor)} <= blocks.keys())
                    restored = {}
                    chests = set()
                    for i, line in enumerate(clean):
                        if "structure_block{" in line:
                            anchor, cells = placed(line)
                            if "integrity:" in line:
                                old, new, score = ("_gr", "_ov0", "#bb_slot_rng") if line.endswith('_gr"}') else (
                                    "_ar", "_ov1", "#bb_slot_air")
                                overlay = line.replace(old + '"}', new + '"}')
                                self.assertIn(overlay, entry)
                                # 1.16.1 sorts each homogeneous placement group by position.
                                self.assertEqual(cells.keys(), placed(overlay)[1].keys())
                                self.assertEqual(anchor, xyz(clean[i + 1].split()[4:7]))
                                self.assertTrue(clean[i + 1].endswith(score + " bastion.temp"))
                                i += 1
                            self.assertEqual(above(anchor), xyz(clean[i + 1].split()[1:4]))
                            self.assertTrue(clean[i + 1].endswith(" redstone_block"))
                            if not {anchor, above(anchor)} <= cells.keys():
                                fill = clean[i + 2].split()
                                self.assertEqual((fill[0], xyz(fill[1:4]), xyz(fill[4:7]), fill[7]),
                                                 ("fill", anchor, above(anchor), "air"))
                                self.assertIn(clean[i + 2], entry)
                            restored.update(cells)
                        elif line.startswith("setblock ") and not line.endswith(" redstone_block"):
                            words = line.split()
                            restored[xyz(words[1:4])] = words[4]
                        elif line.startswith("data merge block "):
                            self.assertIn('Items:[],LootTable:"minecraft:chests/bastion_other"', line)
                            chests.add(xyz(line.split()[3:6]))
                    self.assertEqual(chests, {p for p, state in blocks.items() if state == "chest"})
                    for line in lines("extensions/" + path.format(name[-1])):
                        if "run function bastionbuilder:internal/place/mobs/" in line:
                            pos = xyz(line.split()[2:5])
                            self.assertEqual((blocks[pos], blocks[above(pos)]), ("air", "air"))
                    # Overlay loaders also carve two air cells, sometimes outside the base template.
                    for line in entry:
                        if line.startswith("fill "):
                            words = line.split()
                            p, q = xyz(words[1:4]), xyz(words[4:7])
                            self.assertEqual((above(p), "air"), (q, words[7]))
                            blocks[p] = blocks[q] = restored[p] = restored[q] = "air"
                    for line in entry:
                        if "integrity:" in line:
                            _, overlay = placed(line)
                            self.assertFalse({p for p in overlay if p not in restored or restored[p] != blocks[p]})
                    pieces[name] = blocks

            for old, new in itertools.permutations(names, 2):
                with self.subTest(group=group, old=old, new=new):
                    full = lines(f"fast/{builder}/{slot}_{new}_base_full")
                    patch = {}
                    for i, line in enumerate(full):
                        if "_from_" not in line:
                            continue
                        if len(names) > 2 and f"#bb_slot_prev bastion.temp matches {names.index(old)} " not in line:
                            continue
                        self.assertIn("if score #bb_buried_same kbt.settings matches 1", line)
                        self.assertIn("if score #bb_clean kbt.settings matches 1", line)
                        anchor, cells = placed(line)
                        self.assertEqual(line.split(" run ")[0], full[i + 1].split(" run ")[0])
                        self.assertEqual(above(anchor), xyz(full[i + 1].split("setblock ")[1].split()[:3]))
                        self.assertTrue(full[i + 1].endswith(" redstone_block"))
                        self.assertTrue({anchor, above(anchor)} <= cells.keys())
                        self.assertEqual({"netherrack"}, set(cells.values()))
                        patch.update(cells)
                    self.assertEqual(pieces[old].keys() - pieces[new].keys(), set(patch))


if __name__ == "__main__":
    unittest.main()
