"""Check that each arena restores every block reachable from a tracked position."""
import copy
import itertools
import json
import math
import re
import unittest
from pathlib import Path


PACK = Path(__file__).resolve().parents[1] / "KBT/data/kbt"
OFFSETS = (0, 1024, 512)
PADS = ("home", "buried", "lava")


def commands(name):
    path = PACK / "functions" / (name + ".mcfunction")
    return [s for s in path.read_text(encoding="utf-8").splitlines() if s and not s.startswith("#")]


def matches_pad(line, active, placed=None, owned=(True, True)):
    scores = {"arena_pad": active, "placed_pad": placed, "pad_owned": owned[0], "lava_owned": owned[1]}
    for guard, name, span in re.findall(r"(if|unless) score #(\w+) kbt.settings matches ([\d.]+)", line):
        if name in scores:
            limits = span.split("..")
            if (guard == "if") != (int(limits[0]) <= scores[name] <= int(limits[-1])):
                return False
    if "if score #placed_pad kbt.settings = #arena_pad kbt.settings" in line:
        return placed == active
    return True


def parked_writes(name, active):
    for line in commands(name):
        if matches_pad(line, active):
            if "function kbt:" in line:
                yield from parked_writes(line.split("function kbt:")[1], active)
            else:
                _, _, _, key, objective, value = line.split("run ")[-1].split()
                yield key, objective, int(value)


def relative(words, origin):
    return tuple(n + int(w[1:] or 0) if w.startswith("~") else int(w) for w, n in zip(words, origin))


def refill_boxes(kind, shift, open_floor=False):
    origin = (1000, 0, 0)
    lines = commands(f"arena/reset_type_{kind}" if open_floor else f"arena/buried/refill_type_{kind}")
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
    def test_switch_dispatch(self):
        defaults = (3, 4, 1, 3)
        dispatch = commands("arena/buried/switch/select")
        self.assertIn("execute if score #buried_fast kbt.settings matches 1 "
                      "if score #bb_buried_same kbt.settings matches 0 "
                      "if score #arena_built_type kbt.settings matches 0..3 "
                      "run function kbt:arena/buried/switch/select", commands("arena/buried/prepare"))
        for old, new, start, end, repair, fire in itertools.product(range(4), range(4), range(5),
                                                                   range(5), range(2), range(2)):
            scores = {"arena_built_type": old, "arena_built_shift": start, "gen_target": new,
                      "gen_shift": end, "buried_refill": repair, "arena_fire_dirty": fire}
            calls = []
            for line in dispatch:
                if line.startswith("execute "):
                    condition, line = line.split(" run ")
                    if "unless score #arena_built_type kbt.settings = #gen_target kbt.settings" in condition and old == new:
                        continue
                    checks = re.findall(r"(if|unless) score #(\w+) kbt.settings matches (\d+)", condition)
                    if any((op == "if") != (scores[name] == int(n)) for op, name, n in checks):
                        continue
                if line.startswith("function "):
                    calls.append(line.split("/")[-1])
                else:
                    self.assertTrue(line.startswith("scoreboard players set #switch_cut kbt.settings "))
                    scores["switch_cut"] = int(line.split()[-1])
            special = old != new and not repair and not fire and (start, end) == (defaults[old], defaults[new])
            self.assertEqual(calls, [f"{old}_{new}" if special else f"refill_type_{old}"], scores)

    def test_open_switch_dispatch(self):
        defaults = (3, 4, 1, 3)
        masks = {(1, 0), (2, 0), (2, 3), (3, 0), (3, 2)}
        reset = commands("arena/reset_for_gen")
        guards, = (line for line in reset if line.endswith("run function kbt:arena/switch/select"))
        self.assertLess(reset.index("scoreboard players set #open_cut kbt.settings 0"), reset.index(guards))
        for key in ("bb_inplace", "arena_blocks_dirty", "arena_fire_dirty", "arena_high_dirty",
                    "arena_outer_dirty", "natural_mobs"):
            self.assertIn(f"if score #{key} kbt.settings matches 0 ", guards)
        self.assertIn("if score #arena_floor_dirty kbt.settings matches -1..0 ", guards)
        self.assertIn("unless entity @a[predicate=kbt:mined_since_arm]", guards)
        select = commands("arena/switch/select")
        for old, new, start, end in itertools.product(range(4), range(4), range(5), range(5)):
            scores = {"arena_built_type": old, "arena_built_shift": start, "gen_target": new, "gen_shift": end}
            matches = [line for line in select if all(scores[name] == int(value)
                       for name, value in re.findall(r"if score #(\w+) kbt.settings matches (\d+)", line))]
            special = (old, new) in masks and (start, end) == (defaults[old], defaults[new])
            self.assertEqual(len(matches), int(special), scores)
            if special:
                self.assertTrue(matches[0].endswith("run scoreboard players set #open_cut kbt.settings 1"))
                calls = [line.split("run function kbt:arena/switch/")[1] for line in reset
                         if line.startswith("execute if score #open_cut kbt.settings matches 1 ")
                         and "run function kbt:arena/switch/" in line
                         and all(scores[name] == int(value) for name, value in
                                 re.findall(r"if score #(arena_built_type|gen_target) kbt.settings matches (\d+)", line))]
                self.assertEqual(calls, [f"{old}_{new}"], scores)
                self.assertTrue(any(line.endswith(f"if score #open_cut kbt.settings matches 0 "
                                                  f"run function kbt:arena/reset_type_{old}") for line in reset))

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
        for pad, key in enumerate(("home", "pad", "lava")):
            writes = [l for l in carve if " append from " in l and matches_pad(l, pad)]
            reads = [l for l in commands("arena/buried/close_spawns") if "#arena_pad" in l and matches_pad(l, pad)]
            self.assertEqual(len(writes), 1)
            self.assertIn(f"storage kbt:buried {key} append", writes[0])
            self.assertEqual(len(reads), 2)
            self.assertTrue(all(l.endswith("storage kbt:buried " + key) for l in reads))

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
        modes = ("survival", "creative", "spectator")
        owners = list(itertools.product((False, True), repeat=2))
        for active, visitor, mode, owned in itertools.product(range(3), range(3), modes, owners):
            with self.subTest(active=active, visitor=visitor, mode=mode, owned=owned):
                actions = []
                for rule in rules:
                    if not matches_pad(rule, active, owned=owned):
                        continue
                    selector = re.search(r"@a\[([^]]+)\]", rule)[1]
                    args = dict(pair.split("=") for pair in selector.split(","))
                    required = args["gamemode"]
                    if (required.lstrip("!") == mode) == required.startswith("!"):
                        continue
                    x = 1000 + OFFSETS[visitor]
                    if int(args["x"]) <= x <= int(args["x"]) + int(args["dx"]):
                        self.assertEqual((int(args["x"]), int(args["dx"])), (x - 72, 143))
                        actions.append(rule.split("run function kbt:arena/")[1])
                expected = []
                if mode != "spectator":
                    if active != visitor:
                        if visitor == 0 or owned[visitor - 1]:
                            expected = ["pad/invalidate_" + PADS[visitor]]
                    else:
                        expected = ["mark_creative_dirty" if mode == "creative" else "buried/watch"]
                self.assertEqual(actions, expected)
        for active, visitor in itertools.permutations(range(3), 2):
            writes = list(parked_writes("arena/pad/invalidate_" + PADS[visitor], active))
            lava_slot = visitor == 2 or (visitor == 0 and active == 2)
            expected = "kbt.lavapark" if lava_slot else "kbt.parked"
            self.assertEqual({objective for _, objective, _ in writes}, {expected})
            self.assertIn(("#arena_built_type", expected, -2), writes)
            self.assertIn(("#arena_fire_dirty", expected, 1), writes)

    def test_cleanup_follows_pad(self):
        for pad, offset in enumerate(OFFSETS):
            prepare = [l for l in commands("arena/buried/prepare") if matches_pad(l, pad)]
            clear, = [l for l in prepare if "run kill @e[" in l]
            self.assertIn(f"x={936 + offset},y=128,z=936,dx=127,dy=127,dz=127", clear)
            watch, = [l for l in commands("arena/buried/watch") if "positioned" in l and matches_pad(l, pad)]
            self.assertIn(f"positioned {offset}.0 0 0.0", watch)
        begin = commands("arena/drop_cleanup/begin")
        self.assertIn("scoreboard players operation #arena_drop_pad kbt.settings = #arena_pad kbt.settings", begin)
        cleanup = commands("arena/drop_cleanup/tick")
        stop = next(i for i, l in enumerate(cleanup) if
                    "unless score #arena_drop_pad kbt.settings = #arena_pad kbt.settings" in l and
                    l.endswith("set #arena_drop_ticks kbt.settings 0"))
        self.assertLess(stop, next(i for i, l in enumerate(cleanup) if "run function kbt:arena/clear_ground_items" in l))

    def test_open_reset_covers_the_same_footprint_above_the_floor(self):
        for kind, shifts in enumerate(((0, 1, 2, 3), (0, 1, 4), (0, 1), (0, 1, 3))):
            for shift in shifts:
                with self.subTest(kind=kind, shift=shift):
                    buried = list(refill_boxes(kind, shift))
                    bounds = [(min(x[0] for x in axis), max(x[1] for x in axis)) for axis in zip(*buried)]
                    bounds[1] = (129, bounds[1][1])
                    boxes = list(refill_boxes(kind, shift, open_floor=True))
                    self.assertEqual(sum(map(volume, boxes)), volume(bounds))
                    for box in boxes:
                        self.assertTrue(0 < volume(box) <= 32768)
                        self.assertTrue(all(lo <= x <= y <= hi for (lo, hi), (x, y) in zip(bounds, box)))
                    for a, b in itertools.combinations(boxes, 2):
                        self.assertTrue(any(i > l or k > j for (i, j), (k, l) in zip(a, b)))

    def test_bridge_lava_update_order(self):
        # Merging columns changes nine lava levels after Bridge, Treasure, then Bridge.
        columns = ((969, 975), (976, 991), (992, 1007), (1008, 1023), (1024, 1024))
        rows = ((984, 991), (992, 1007), (1008, 1023), (1024, 1039), (1040, 1047))
        layers = ((192, 193), (160, 191), (129, 159))
        expected = [(x, y, z) for x, z, y in itertools.product(columns, rows, layers)]
        self.assertEqual(list(refill_boxes(0, 0, open_floor=True)), expected)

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
        for pad, offset in enumerate(OFFSETS):
            entry, = [l for l in active if matches_pad(l, pad)]
            self.assertIn(f"positioned {936 + offset} 128 936 run function kbt:arena/buried/refill_touched_x", entry)
            full, = [l for l in commands("arena/buried/fill_filtered") if matches_pad(l, pad)]
            self.assertIn(f"positioned {1000 + offset} 0 1000 run function kbt:arena/buried/fill", full)

    def test_same_type_repairs_use_the_active_builder_origin(self):
        lines = commands("arena/buried/repair_same")
        coverage = next(line for line in lines if line.endswith("set #fix_inside kbt.settings 1"))
        for axis in "xz":
            self.assertIn(f"#fix_min_{axis} kbt.settings matches -38..", coverage)
            self.assertIn(f"#fix_max_{axis} kbt.settings matches ..45", coverage)
        self.assertIn("#fix_max_y kbt.settings matches ..197", coverage)
        self.assertEqual(lines[-1], "execute unless score #fix_inside kbt.settings matches 1 run function kbt:arena/repair")
        self.assertEqual(commands("arena/generate/build")[-1], "function kbt:arena/generate/place")
        place = commands("arena/generate/place")
        self.assertTrue(any(line.endswith("run function bastionbuilder:generate") for line in place))
        for line in place:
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

    def test_fresh_placement_resumes_only_while_loading(self):
        loading = commands("practice/loading/generate")
        self.assertIn("execute unless score #gp_replay kbt.settings matches 1 run scoreboard players set "
                      "#gp_slice kbt.settings 1", loading[:loading.index("function kbt:arena/generate_selected")])
        self.assertEqual(commands("practice/loading/pause")[-1],
                         "schedule function kbt:practice/loading/continue 1t replace")
        check, resume = commands("practice/loading/continue")
        for line in (check, resume):
            self.assertTrue(line.startswith("execute if score #gp_loading kbt.settings matches 5 "))
        self.assertTrue(check.endswith("function kbt:practice/loading/check_owner"))
        self.assertTrue(resume.endswith("function kbt:practice/loading/place"))
        cancel = commands("practice/loading/cancel")
        self.assertIn("schedule clear kbt:practice/loading/continue", cancel)
        self.assertIn("function kbt:arena/invalidate", commands("practice/loading/discard"))
        second = commands("practice/loading/place")
        self.assertEqual(second[-1], "function kbt:practice/loading/generated")
        for pad, offset in enumerate(OFFSETS):
            calls = [line for line in second if line.endswith("function kbt:arena/generate/place")
                     and matches_pad(line, pad)]
            self.assertEqual(len(calls), 1)
            self.assertIn(f"positioned {1000 + offset} 0 1000 ", calls[0])

    def test_invalid_tracking_falls_back_before_reset(self):
        build = commands("arena/generate/build")
        first = next(i for i, line in enumerate(build) if line.endswith("function kbt:arena/west/check"))
        for axis in "xyz":
            self.assertIn("execute if score #buried_outside kbt.settings matches 0..1 "
                          f"unless score #buried_min_{axis} kbt.settings <= #buried_max_{axis} kbt.settings "
                          "run function kbt:arena/invalidate", build[:first])

    def test_bridge_west_limits(self):
        watch = commands("arena/west/watch")
        for pad, offset in enumerate(OFFSETS):
            lines = [line for line in watch if f"#arena_pad kbt.settings matches {pad} " in line]
            self.assertEqual(len(lines), 2)
            self.assertIn(f"@a[gamemode=!spectator,x={972 + offset},y=120,z=928,dx=99,dy=143,dz=143]", lines[0])
            self.assertIn(f"@a[gamemode=creative,x={928 + offset},y=120,z=928,dx=143,dy=143,dz=143]", lines[1])
            self.assertTrue(all(line.endswith("set #west_watch kbt.settings 0") for line in lines))
        for name in ("arena/west/placed", "arena/west/check"):
            self.assertIn("execute unless score #buried_max_x kbt.settings matches 936..971 "
                          "run scoreboard players set #west_watch kbt.settings 0", commands(name))
        self.assertTrue(any(line.endswith("function kbt:arena/west/watch") for line in commands("tick_nether")))
        self.assertTrue(commands("practice/restart")[0].endswith("function kbt:arena/west/watch"))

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
        for pad, offset in enumerate(OFFSETS):
            for cmd, op in (("arena/buried/read_pos", "remove"), ("arena/repair_at", "add")):
                delta = sum(int(l.split()[-1]) for l in commands(cmd) if
                            f"players {op} #buried_x " in l and "#arena_pad" in l and matches_pad(l, pad))
                self.assertEqual(delta, offset)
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
                markers = [line for line in reward if "advancements=" in line]
                revoke = reward.index(f"advancement revoke @s only kbt:debug/{name}")
                self.assertTrue(all(reward.index(line) < revoke for line in markers))
                base = [key for key in criteria if not key.startswith(("pad_", "lava_"))]
                self.assertEqual(len(criteria), 3 * len(base))
                for pad, prefix in enumerate(("", "pad_", "lava_")):
                    for key in base:
                        criterion = copy.deepcopy(criteria[key])
                        limits = criterion["conditions"]["location"]["position"]["x"]
                        for end in ("min", "max"):
                            limits[end] = round(limits[end] + OFFSETS[pad], 3)
                        self.assertEqual(criterion, criteria[prefix + key])
                        hits = []
                        for line in markers:
                            flags = re.findall(r"(\w+)=(true|false)", line)
                            self.assertTrue(all(k in criteria for k, _ in flags))
                            hit = all((k == prefix + key) == (v == "true") for k, v in flags)
                            if hit == line.startswith("execute if "):
                                hits.append(int(line.split()[-1]))
                        self.assertEqual(hits, [pad] if pad else [])
                    for active, owned in itertools.product(range(3), itertools.product((False, True), repeat=2)):
                        actions = [l for l in reward[revoke + 1:] if matches_pad(l, active, pad, owned)]
                        if active == pad:
                            self.assertTrue(actions)
                            self.assertTrue(all("if score #placed_pad kbt.settings = #arena_pad kbt.settings" in l
                                                for l in actions))
                        elif name == "placed_block" and (pad == 0 or owned[pad - 1]):
                            self.assertEqual(len(actions), 1)
                            self.assertTrue(actions[0].endswith("pad/invalidate_" + PADS[pad]))
                        else:
                            self.assertEqual(actions, [])


if __name__ == "__main__":
    unittest.main()
