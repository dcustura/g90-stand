#!/usr/bin/env python3
"""Print make rules for every Export: each Design's Layout and Test Pieces, per Variant.

Designs are the *.scad files in the Project root. Variants come from the
matching <design>.json; a Design without one builds once as "default".
Test Pieces come from the Design's `test_pieces` list, read by rendering
it with part="manifest".
"""
import json
import re
import shlex
import subprocess
import sys
import tempfile
from pathlib import Path

openscad, build, fmt = sys.argv[1:4]


def slug(name):
    return re.sub(r"[^a-z0-9]+", "-", name.lower()).strip("-")


def variants(design):
    params = design.with_suffix(".json")
    if not params.exists():
        return params, {"default": None}
    names = json.loads(params.read_text())["parameterSets"]
    found = {}
    for name in names:
        key = slug(name)
        if key in found:
            sys.exit(f"{params}: Variants {found[key]!r} and {name!r} share the file name {key!r}")
        found[key] = name
    return params, found


def test_pieces(design):
    with tempfile.TemporaryDirectory() as tmp:
        echo = Path(tmp) / "manifest.echo"
        # -q would also silence the echo file, so discard console output instead.
        subprocess.run([openscad, "-o", str(echo), "-D", 'part="manifest"', str(design)],
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        match = re.search(r"ECHO: test_pieces = (\[.*\])", echo.read_text())
    return json.loads(match.group(1)) if match else []


targets = []
for design in sorted(Path(".").glob("*.scad")):
    params, design_variants = variants(design)
    deps = [str(design)] + ([str(params)] if params.exists() else [])
    views = [("layout", "layout")] + [(f"test_{t}", f"test_{t}") for t in test_pieces(design)]
    for vslug, vname in design_variants.items():
        variant_args = ["-p", str(params), "-P", vname] if vname else []
        for view, part in views:
            suffix = "" if view == "layout" else f"-{slug(part.removeprefix('test_'))}"
            out = f"{build}/{design.stem}-{vslug}{suffix}.{fmt}"
            cmd = [openscad, "--hardwarnings", "-q", "-o", out, "-d", f"{out}.d",
                   *variant_args, "-D", f'part="{part}"', str(design)]
            targets.append(out)
            print(f"{out}: {' '.join(deps)} | {build}")
            print("\t" + shlex.join(cmd).replace("$", "$$"))
            print()

print("EXPORTS := " + " ".join(targets))
