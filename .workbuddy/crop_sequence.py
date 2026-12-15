#!/usr/bin/env python3
"""Crop a GameMaker Studio 2 sequence .yy file to an inclusive frame range."""
import copy
import json
import math
import os
import re
import shutil
import sys

PATH = r"D:/.GMS2 project/thunder-fighter-project/sequences/seq_enemy_boss_mini_og4_intro/seq_enemy_boss_mini_og4_intro.yy"
CROP_START = 56.0
CROP_END_FRAME = 112.0
CROP_END = CROP_END_FRAME  # cropped span [56, 112], new timeline [0, 56]
NEW_LENGTH = CROP_END - CROP_START
EPS = 1e-10


def load_yy(path):
    text = open(path, encoding="utf-8-sig").read()
    # GameMaker's JSON dialect has trailing commas.
    text = re.sub(r",(\s*[}\]])", r"\1", text)
    return json.loads(text)


def clean_num(v):
    if isinstance(v, float):
        if abs(v) < 1e-12:
            return 0.0
        # Keep enough precision for curve splitting while avoiding binary noise.
        r = round(v, 9)
        if r == 0:
            return 0.0
        return r
    return v


def fmt_primitive(v):
    if v is None:
        return "null"
    if v is True:
        return "true"
    if v is False:
        return "false"
    if isinstance(v, (int, float)):
        v = clean_num(v)
        if isinstance(v, float) and math.isfinite(v):
            return repr(v)
        return str(v)
    if isinstance(v, str):
        return json.dumps(v, ensure_ascii=False)
    raise TypeError(type(v))


def dumps_yy(obj, indent="  ", level=0):
    """Emit GameMaker-style indented JSON with trailing commas."""
    if isinstance(obj, dict):
        if not obj:
            return "{}"
        out = ["{"]
        pad = indent * (level + 1)
        for k, v in obj.items():
            out.append(pad + json.dumps(k, ensure_ascii=False) + ":" + dumps_yy(v, indent, level + 1) + ",")
        out.append(indent * level + "}")
        return "\n".join(out)
    if isinstance(obj, list):
        if not obj:
            return "[]"
        out = ["["]
        pad = indent * (level + 1)
        for v in obj:
            out.append(pad + dumps_yy(v, indent, level + 1) + ",")
        out.append(indent * level + "]")
        return "\n".join(out)
    return fmt_primitive(obj)


# ---------------------------------------------------------------------------
# Cubic Bezier curve helpers
# ---------------------------------------------------------------------------

def bezier(p0, p1, p2, p3, u):
    v = 1.0 - u
    return (
        v * v * v * p0[0] + 3.0 * v * v * u * p1[0] + 3.0 * v * u * u * p2[0] + u * u * u * p3[0],
        v * v * v * p0[1] + 3.0 * v * v * u * p1[1] + 3.0 * v * u * u * p2[1] + u * u * u * p3[1],
    )


def split_cubic(p0, p1, p2, p3, u):
    q0 = (p0[0] + (p1[0] - p0[0]) * u, p0[1] + (p1[1] - p0[1]) * u)
    q1 = (p1[0] + (p2[0] - p1[0]) * u, p1[1] + (p2[1] - p1[1]) * u)
    q2 = (p2[0] + (p3[0] - p2[0]) * u, p2[1] + (p3[1] - p2[1]) * u)
    r0 = (q0[0] + (q1[0] - q0[0]) * u, q0[1] + (q1[1] - q0[1]) * u)
    r1 = (q1[0] + (q2[0] - q1[0]) * u, q1[1] + (q2[1] - q1[1]) * u)
    s = (r0[0] + (r1[0] - r0[0]) * u, r0[1] + (r1[1] - r0[1]) * u)
    return (p0, q0, r0, s), (s, r1, q2, p3)


def solve_x_for_u(p0, p1, p2, p3, target_x):
    """x(u) is monotone for GameMaker curve handles; bisection is robust."""
    lo, hi = 0.0, 1.0
    for _ in range(90):
        mid = (lo + hi) * 0.5
        if bezier(p0, p1, p2, p3, mid)[0] < target_x:
            lo = mid
        else:
            hi = mid
    return (lo + hi) * 0.5


def clamp_u(v):
    if v < 0.0:
        return 0.0
    if v > 1.0:
        return 1.0
    return v


def points_to_segments(points):
    segs = []
    for a, b in zip(points, points[1:]):
        p0 = (float(a["x"]), float(a["y"]))
        p1 = (float(a["x"]) + float(a["th1"]), float(a["y"]) + float(a["tv1"]))
        p2 = (float(b["x"]) + float(b["th0"]), float(b["y"]) + float(b["tv0"]))
        p3 = (float(b["x"]), float(b["y"]))
        segs.append((p0, p1, p2, p3))
    return segs


def slice_channel(points, xa, xb):
    """Return an exact sub-curve on [xa, xb], renormalized to x in [0, 1]."""
    if not points:
        return copy.deepcopy(points)
    # Whole curve: keep original data exactly.
    if xa <= EPS and xb >= 1.0 - EPS:
        return copy.deepcopy(points)

    subsegments = []
    for p0, p1, p2, p3 in points_to_segments(points):
        sx0, sx1 = p0[0], p3[0]
        if sx1 <= xa + EPS or sx0 >= xb - EPS:
            continue
        if xa <= sx0 + EPS:
            u0 = 0.0
        elif xa >= sx1 - EPS:
            u0 = 1.0
        else:
            u0 = solve_x_for_u(p0, p1, p2, p3, xa)
        if xb >= sx1 - EPS:
            u1 = 1.0
        elif xb <= sx0 + EPS:
            u1 = 0.0
        else:
            u1 = solve_x_for_u(p0, p1, p2, p3, xb)
        u0 = clamp_u(u0)
        u1 = clamp_u(u1)
        if u1 <= u0 + 1e-12:
            continue

        cur = (p0, p1, p2, p3)
        if u0 > 1e-12:
            cur = split_cubic(*cur, u0)[1]
        if u1 < 1.0 - 1e-12:
            denom = 1.0 - u0
            uu = (u1 - u0) / denom if denom > 1e-15 else 1.0
            if uu < 1.0 - 1e-12:
                cur = split_cubic(*cur, clamp_u(uu))[0]
        subsegments.append(cur)

    if not subsegments:
        raise RuntimeError(f"Empty curve slice for x range [{xa}, {xb}]")

    anchors = []
    for idx, (c0, c1, c2, c3) in enumerate(subsegments):
        if idx == 0:
            anchors.append({
                "th0": 0.0,
                "th1": c1[0] - c0[0],
                "tv0": 0.0,
                "tv1": c1[1] - c0[1],
                "x": c0[0],
                "y": c0[1],
            })
        else:
            prev = anchors[-1]
            if abs(prev["x"] - c0[0]) > 1e-6 or abs(prev["y"] - c0[1]) > 1e-5:
                raise RuntimeError("Curve segments do not join exactly")
            prev["th1"] = c1[0] - prev["x"]
            prev["tv1"] = c1[1] - prev["y"]
        anchors.append({
            "th0": c2[0] - c3[0],
            "th1": 0.0,
            "tv0": c2[1] - c3[1],
            "tv1": 0.0,
            "x": c3[0],
            "y": c3[1],
        })

    xmin = anchors[0]["x"]
    xmax = anchors[-1]["x"]
    span = xmax - xmin
    if span <= 0:
        raise RuntimeError("Zero curve span after slicing")
    last_i = len(anchors) - 1
    for i, a in enumerate(anchors):
        if i == 0:
            a["x"] = 0.0
        elif i == last_i:
            a["x"] = 1.0
        else:
            a["x"] = (a["x"] - xmin) / span
        a["th0"] = a["th0"] / span
        a["th1"] = a["th1"] / span
        for k in ("th0", "th1", "tv0", "tv1", "x", "y"):
            a[k] = clean_num(a[k])
    return anchors


def curve_value_at_x(points, x):
    if x <= points[0]["x"] + EPS:
        return float(points[0]["y"])
    if x >= points[-1]["x"] - EPS:
        return float(points[-1]["y"])
    for a, b in zip(points, points[1:]):
        if a["x"] - EPS <= x <= b["x"] + EPS:
            p0 = (float(a["x"]), float(a["y"]))
            p1 = (float(a["x"]) + float(a["th1"]), float(a["y"]) + float(a["tv1"]))
            p2 = (float(b["x"]) + float(b["th0"]), float(b["y"]) + float(b["tv0"]))
            p3 = (float(b["x"]), float(b["y"]))
            u = solve_x_for_u(p0, p1, p2, p3, x)
            return bezier(p0, p1, p2, p3, u)[1]
    raise RuntimeError("x outside curve")


# ---------------------------------------------------------------------------
# Track cropping
# ---------------------------------------------------------------------------

def has_curve(kf):
    return any(ch.get("EmbeddedAnimCurve") for ch in kf.get("Channels", {}).values())


def static_keys(track):
    kfs = track.get("keyframes", {}).get("Keyframes", [])
    return [k for k in kfs if k.get("Length") == 1.0 and not has_curve(k)]


def crop_track_keyframes(track, orig_length, stats):
    rt = track.get("resourceType")
    kfs = track.get("keyframes", {}).get("Keyframes", [])
    if not kfs:
        return True  # group / container handled by caller

    new_keys = []

    if rt == "GMGraphicTrack":
        for kf in kfs:
            k = float(kf["Key"])
            ln = float(kf["Length"])
            a = max(k, CROP_START)
            b = min(k + ln, CROP_END)
            if b <= a + EPS:
                continue
            nk = copy.deepcopy(kf)
            nk["Key"] = a - CROP_START
            nk["Length"] = b - a
            new_keys.append(nk)
            stats["kept_keys"] += 1
        if not new_keys:
            stats["dropped_graphic_tracks"] += 1
            return False
    else:
        # Static/hold keys (Length 1, no embedded curve) persist until the next
        # key on the track (or sequence end). Curve/interval keys cover
        # [Key, Key + Length].
        kfs_sorted = sorted(kfs, key=lambda x: float(x["Key"]))
        boundary_clamped = False
        END_SNAP = 0.0001
        for idx, kf in enumerate(kfs_sorted):
            k = float(kf["Key"])
            ln = float(kf["Length"])
            if not has_curve(kf) and ln == 1.0:
                if abs(k - CROP_END) <= EPS and CROP_END - END_SNAP > CROP_START + EPS:
                    # A key exactly at the crop end still defines the end-boundary state.
                    # GameMaker itself uses length-0.0001 end keys; snap it inside the range.
                    nk = copy.deepcopy(kf)
                    nk["Key"] = (CROP_END - END_SNAP) - CROP_START
                    nk["Length"] = 1.0
                    new_keys.append(nk)
                    stats["kept_keys"] += 1
                    stats["kept_static_keys"] += 1
                    boundary_clamped = True
                    continue
                next_k = float(kfs_sorted[idx + 1]["Key"]) if idx + 1 < len(kfs_sorted) else orig_length
                active_end = max(k + 1.0, next_k)
                a = max(k, CROP_START)
                b = min(active_end, CROP_END)
                if boundary_clamped:
                    b = min(b, CROP_END - END_SNAP)
                if b <= a + EPS:
                    continue
                nk = copy.deepcopy(kf)
                nk["Key"] = a - CROP_START
                # Static non-curve keys are short 1-frame markers that hold
                # until the next key; stretching Length only affects timeline UI.
                nk["Length"] = 1.0
                new_keys.append(nk)
                stats["kept_keys"] += 1
                stats["kept_static_keys"] += 1
            else:
                a = max(k, CROP_START)
                b = min(k + ln, CROP_END)
                if b <= a + EPS:
                    continue
                nk = copy.deepcopy(kf)
                nk["Key"] = a - CROP_START
                nk["Length"] = b - a
                if ln <= 0:
                    raise RuntimeError("Non-positive keyframe length")
                xa = (a - k) / ln
                xb = (b - k) / ln
                for ck, cv in list(nk.get("Channels", {}).items()):
                    ec = cv.get("EmbeddedAnimCurve")
                    if not ec:
                        continue
                    for ch in ec.get("channels", []):
                        ch["points"] = slice_channel(ch["points"], xa, xb)
                        stats["sliced_curves"] += 1
                new_keys.append(nk)
                stats["kept_keys"] += 1
                if has_curve(kf):
                    stats["kept_curve_keys"] += 1

        if boundary_clamped:
            boundary_local = (CROP_END - END_SNAP) - CROP_START
            for nk in new_keys:
                if has_curve(nk):
                    continue
                nk_end = float(nk["Key"]) + float(nk["Length"])
                if float(nk["Key"]) < boundary_local - EPS and nk_end > boundary_local + EPS:
                    nk["Length"] = boundary_local - float(nk["Key"])

        if not new_keys:
            stats["dropped_property_tracks"] += 1
            return False

    new_keys.sort(key=lambda x: float(x["Key"]))
    track["keyframes"]["Keyframes"] = new_keys
    return True


def crop_track(track, orig_length, stats):
    rt = track.get("resourceType")
    if rt == "GMGroupTrack":
        new_children = [crop_track(c, orig_length, stats) for c in track.get("tracks", [])]
        new_children = [c for c in new_children if c is not None]
        if not new_children:
            stats["dropped_groups"] += 1
            return None
        track["tracks"] = new_children
        return track

    ok = crop_track_keyframes(track, orig_length, stats)
    if not ok:
        return None

    # Property tracks may have children too in theory; keep recursion safe.
    if track.get("tracks"):
        kids = [crop_track(c, orig_length, stats) for c in track["tracks"]]
        track["tracks"] = [c for c in kids if c is not None]
    return track


def crop_sequence(data):
    stats = {
        "kept_keys": 0,
        "kept_static_keys": 0,
        "kept_curve_keys": 0,
        "sliced_curves": 0,
        "dropped_graphic_tracks": 0,
        "dropped_property_tracks": 0,
        "dropped_groups": 0,
        "dropped_root_tracks": 0,
    }
    orig_length = float(data["length"])
    new_roots = []
    for root in data["tracks"]:
        r = crop_track(root, orig_length, stats)
        if r is None:
            stats["dropped_root_tracks"] += 1
        else:
            new_roots.append(r)
    data["tracks"] = new_roots
    data["length"] = NEW_LENGTH
    return data, stats


# ---------------------------------------------------------------------------
# Evaluation / verification against original
# ---------------------------------------------------------------------------

def eval_curve_key(kf, t):
    k = float(kf["Key"])
    ln = float(kf["Length"])
    x = (t - k) / ln
    if x < -1e-9 or x > 1.0 + 1e-9:
        return None
    x = min(1.0, max(0.0, x))
    vals = {}
    for ck, cv in kf["Channels"].items():
        ec = cv.get("EmbeddedAnimCurve")
        if ec:
            vals[ck] = {
                ch["name"]: curve_value_at_x(ch["points"], x)
                for ch in ec.get("channels", [])
            }
        else:
            if "RealValue" in cv:
                vals[ck] = ("Real", float(cv["RealValue"]))
            elif "Colour" in cv:
                vals[ck] = ("Colour", cv["Colour"])
            elif "Id" in cv:
                vals[ck] = ("Sprite", cv["Id"]["name"])
    return vals


def eval_static_key(kf):
    vals = {}
    for ck, cv in kf["Channels"].items():
        if "RealValue" in cv:
            vals[ck] = ("Real", float(cv["RealValue"]))
        elif "Colour" in cv:
            vals[ck] = ("Colour", cv["Colour"])
        elif "Id" in cv:
            vals[ck] = ("Sprite", cv["Id"]["name"])
    return vals


def eval_track(track, t):
    """Evaluate effective state on a track at time t (original or rebased)."""
    kfs = track.get("keyframes", {}).get("Keyframes", [])
    rt = track.get("resourceType")
    if rt == "GMGraphicTrack":
        for kf in kfs:
            k = float(kf["Key"]); ln = float(kf["Length"])
            if k - EPS <= t <= k + ln + EPS:
                ch = kf["Channels"].get("0", {})
                if "Id" in ch:
                    return ("Sprite", ch["Id"]["name"])
        return None

    if not kfs:
        return None
    kfs_sorted = sorted(kfs, key=lambda x: float(x["Key"]))
    for idx, kf in enumerate(kfs_sorted):
        k = float(kf["Key"]); ln = float(kf["Length"])
        next_k = float(kfs_sorted[idx + 1]["Key"]) if idx + 1 < len(kfs_sorted) else None
        if has_curve(kf):
            if k - EPS <= t <= k + ln + EPS:
                return eval_curve_key(kf, t)
        else:
            # Non-curve keys are held/step keys: value applies until the next
            # key on the same track (or through the sequence end).
            if k - EPS <= t and (next_k is None or t < next_k - EPS):
                return eval_static_key(kf)
            if abs(t - k) <= EPS:
                return eval_static_key(kf)
    return None

def collect_paths(tracks, prefix=()):
    out = {}
    for t in tracks:
        name = t.get("name")
        key = prefix + (t.get("resourceType"), name)
        out[key] = t
        if t.get("tracks"):
            out.update(collect_paths(t["tracks"], key))
    return out


def compare_values(a, b, tol=2e-4):
    if type(a) != type(b):
        return False
    if isinstance(a, dict):
        if set(a.keys()) != set(b.keys()):
            return False
        return all(compare_values(a[k], b[k], tol) for k in a)
    if isinstance(a, tuple):
        if len(a) != len(b):
            return False
        return all(compare_values(x, y, tol) for x, y in zip(a, b))
    if isinstance(a, (int, float)) and isinstance(b, (int, float)):
        return abs(a - b) <= tol * max(1.0, abs(a), abs(b))
    return a == b


def compare_original_and_cropped(orig, cropped):
    o_map = collect_paths(orig["tracks"])
    c_map = collect_paths(cropped["tracks"])
    problems = []
    checks = 0
    for path, ct in c_map.items():
        ot = o_map.get(path)
        if ot is None:
            problems.append(f"new path not in original: {path}")
            continue
        for old_t in (56.0, 112.0):
            new_t = old_t - CROP_START
            ov = eval_track(ot, old_t)
            cv = eval_track(ct, new_t)
            checks += 1
            if not compare_values(ov, cv):
                problems.append(f"value mismatch at old {old_t} new {new_t} {path}: orig={ov} crop={cv}")
    # Any original graphic/property track active at old 56 or 112 should exist.
    for path, ot in o_map.items():
        if ot.get("resourceType") == "GMGroupTrack":
            continue
        if path not in c_map:
            for old_t in (56.0, 112.0):
                ov = eval_track(ot, old_t)
                if ov is not None:
                    problems.append(f"active original track removed at old {old_t}: {path} -> {ov}")
    # Structural bounds.
    def walk_bounds(tracks):
        bad = []
        for t in tracks:
            kfs = t.get("keyframes", {}).get("Keyframes", [])
            for kf in kfs:
                k = float(kf["Key"]); ln = float(kf["Length"])
                if k < -EPS or k > NEW_LENGTH + EPS or ln <= 0 or k + ln > NEW_LENGTH + EPS:
                    bad.append((t.get("resourceType"), t.get("name"), k, ln))
                for cv in kf.get("Channels", {}).values():
                    ec = cv.get("EmbeddedAnimCurve")
                    if ec:
                        for ch in ec.get("channels", []):
                            pts = ch["points"]
                            if abs(pts[0]["x"]) > 1e-7 or abs(pts[-1]["x"] - 1.0) > 1e-7:
                                bad.append(("curve-x", ec.get("name"), ch["name"], pts[0]["x"], pts[-1]["x"]))
            bad.extend(walk_bounds(t.get("tracks", [])))
        return bad
    bounds = walk_bounds(cropped["tracks"])
    return checks, problems, bounds


def summarize(orig, cropped, stats):
    def counts(tracks):
        c = {"GMGraphicTrack": 0, "GMGroupTrack": 0, "GMRealTrack": 0, "GMColourTrack": 0, "keys": 0, "curves": 0}
        def rec(t):
            rt = t.get("resourceType")
            if rt in c:
                c[rt] += 1
            kfs = t.get("keyframes", {}).get("Keyframes", [])
            c["keys"] += len(kfs)
            for kf in kfs:
                for cv in kf.get("Channels", {}).values():
                    if cv.get("EmbeddedAnimCurve"):
                        c["curves"] += 1
            for ch in t.get("tracks", []):
                rec(ch)
        for t in tracks:
            rec(t)
        return c
    print("stats:", stats)
    print("original counts:", counts(orig["tracks"]))
    print("cropped counts:", counts(cropped["tracks"]))
    print("length:", orig["length"], "->", cropped["length"])


def main():
    write = "--write" in sys.argv
    orig = load_yy(PATH)
    orig_backup = copy.deepcopy(orig)
    cropped, stats = crop_sequence(copy.deepcopy(orig))
    summarize(orig, cropped, stats)
    checks, problems, bounds = compare_original_and_cropped(orig_backup, cropped)
    print(f"boundary evaluations compared: {checks}")
    print(f"boundary problems: {len(problems)}")
    for p in problems[:20]:
        print("  PROBLEM:", p)
    print(f"bounds problems: {len(bounds)}")
    for b in bounds[:20]:
        print("  BOUNDS:", b)
    if problems or bounds:
        print("NOT WRITING due to validation problems")
        return 1
    if write:
        backup_dir = os.path.join(os.path.dirname(os.path.dirname(os.path.dirname(PATH))), ".workbuddy", "backups")
        os.makedirs(backup_dir, exist_ok=True)
        backup_path = os.path.join(backup_dir, os.path.basename(PATH) + ".before_crop_56_112.bak")
        if not os.path.exists(backup_path):
            shutil.copy2(PATH, backup_path)
        out = dumps_yy(cropped) + "\n"
        with open(PATH, "w", encoding="utf-8", newline="\n") as f:
            f.write(out)
        print("WROTE", PATH, "bytes", len(out.encode("utf-8")))
        print("BACKUP", backup_path)
    else:
        print("DRY RUN only (pass --write to modify file)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
