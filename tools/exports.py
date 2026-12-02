#!/usr/bin/env python3
"""Print make rules for every Export: each Design's Layout and Test Pieces, per Variant,
and for each Design's Illustration.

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

openscad, build, export_format = sys.argv[1:4]


def slug(name):
    return re.sub(r"[^a-z0-9]+", "-", name.lower()).strip("-")


def variants(variants_file):
    """Map each Variant's file-name slug to its name; None means the Design's defaults."""
    if not variants_file.exists():
        return {"default": None}
    by_slug = {}
    for name in json.loads(variants_file.read_text())["parameterSets"]:
        key = slug(name)
        if key in by_slug:
            sys.exit(f"{variants_file}: Variants {by_slug[key]!r} and {name!r} share the file name {key!r}")
        by_slug[key] = name
    return by_slug


def test_pieces(design):
    with tempfile.TemporaryDirectory() as tmp:
        echo = Path(tmp) / "manifest.echo"
        # -q would also silence the echo file, so discard console output instead.
        subprocess.run([openscad, "-o", str(echo), "-D", 'part="manifest"', str(design)],
                       check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        match = re.search(r"ECHO: test_pieces = (\[.*\])", echo.read_text())
    return json.loads(match.group(1)) if match else []


exports = []
for design in sorted(Path(".").glob("*.scad")):
    variants_file = design.with_suffix(".json")
    deps = [str(design)] + ([str(variants_file)] if variants_file.exists() else [])
    # (value of the `part` Parameter, file-name suffix)
    views = [("layout", "")] + [(f"test_{name}", f"-{slug(name)}") for name in test_pieces(design)]
    for variant_slug, variant_name in variants(variants_file).items():
        variant_args = ["-p", str(variants_file), "-P", variant_name] if variant_name else []
        for part_value, suffix in views:
            out = f"{build}/{design.stem}-{variant_slug}{suffix}.{export_format}"
            cmd = [openscad, "--hardwarnings", "-q", "-o", out, "-d", f"{out}.d",
                   *variant_args, "-D", f'part="{part_value}"', str(design)]
            exports.append(out)
            print(f"{out}: {' '.join(deps)}")
            # mkdir in the recipe, not as a prerequisite: `make clean all` deletes build/ mid-run.
            print(f"\t@mkdir -p {shlex.quote(build)}")
            print("\t" + shlex.join(cmd).replace("$", "$$"))
            print()

print("EXPORTS := " + " ".join(exports))
print()

# One Illustration per Design: the Assembly of its first Variant (or its defaults),
# fully rendered so the `%` Counterparts and Keep-out Zones drop out. It is committed
# under docs/ for the README, so it is built only by `make illustrations`.
illustrations = []
for design in sorted(Path(".").glob("*.scad")):
    variants_file = design.with_suffix(".json")
    deps = [str(design)] + ([str(variants_file)] if variants_file.exists() else [])
    variant_name = next(iter(variants(variants_file).values()))
    variant_args = ["-p", str(variants_file), "-P", variant_name] if variant_name else []
    out = f"docs/{design.stem}.png"
    cmd = [openscad, "--hardwarnings", "-q", "--render", "-o", out, *variant_args,
           "-D", 'part="assembly"', "--camera=0,0,0,60,0,25,0", "--viewall", "--autocenter",
           "--imgsize=2400,1600", str(design)]
    # --viewall leaves a wide margin; trim it and pad evenly in the background colour.
    trim = ["mogrify", "-trim", "+repage", "-bordercolor", "#ffffe5", "-border", "60", out]
    illustrations.append(out)
    print(f"{out}: {' '.join(deps)}")
    print("\t@mkdir -p docs")
    print("\t" + shlex.join(cmd).replace("$", "$$"))
    print("\t" + shlex.join(trim).replace("$", "$$"))
    print()

print("ILLUSTRATIONS := " + " ".join(illustrations))
