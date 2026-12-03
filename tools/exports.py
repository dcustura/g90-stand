#!/usr/bin/env python3
"""Print make rules for every Export: each Design's Layout and Test Pieces, per Variant;
for each Design's collision check, per Variant; and for each Design's Illustration.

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


def rule(out, deps, *cmds):
    """Print a make rule that makes out's directory, then runs each command: an argument
    list, or a shell line written for make as it stands."""
    print(f"{out}: {' '.join(deps)}")
    # mkdir in the recipe, not as a prerequisite: `make clean all` deletes build/ mid-run.
    print(f"\t@mkdir -p {shlex.quote(str(Path(out).parent))}")
    for cmd in cmds:
        print("\t" + (cmd if isinstance(cmd, str) else shlex.join(cmd).replace("$", "$$")))
    print()


exports = []
checks = []
illustrations = []
for design in sorted(Path(".").glob("*.scad")):
    variants_file = design.with_suffix(".json")
    deps = [str(design)] + ([str(variants_file)] if variants_file.exists() else [])
    design_variants = variants(variants_file)

    def variant_args(name):
        return ["-p", str(variants_file), "-P", name] if name else []

    # (value of the `part` Parameter, file-name suffix)
    views = [("layout", "")] + [(f"test_{name}", f"-{slug(name)}") for name in test_pieces(design)]
    for variant_slug, variant_name in design_variants.items():
        for part_value, suffix in views:
            out = f"{build}/{design.stem}-{variant_slug}{suffix}.{export_format}"
            exports.append(out)
            rule(out, deps, [openscad, "--hardwarnings", "-q", "-o", out, "-d", f"{out}.d",
                             *variant_args(variant_name), "-D", f'part="{part_value}"', str(design)])

        # The collisions view must render empty: an empty top level is how OpenSCAD
        # says no Part overlaps a Counterpart or Keep-out Zone. The check leaves an
        # empty file behind as its stamp; anything rendered is an overlap.
        out = f"{build}/{design.stem}-{variant_slug}.collisions"
        checks.append(out)
        render = shlex.join([openscad, "--hardwarnings", "--export-format=stl", "-o", out, "-d", f"{out}.d",
                             *variant_args(variant_name), "-D", 'part="collisions"', str(design)])
        failed = shlex.quote(f'{out}: Parts overlap a Counterpart or Keep-out Zone; render part="collisions" to see where')
        rule(out, deps,
             f"@log=$$({render.replace('$', '$$')} 2>&1); "
             f"echo \"$$log\" | grep -qx 'Current top level object is empty.' "
             f"|| {{ echo \"$$log\"; rm -f {shlex.quote(out)}; echo {failed.replace('$', '$$')} >&2; exit 1; }}",
             ["touch", out])

    # Two Illustrations per Design, its Assembly and its Layout, of its first Variant (or
    # its defaults). Fully rendered, so the Assembly's `%` Counterparts and Keep-out Zones
    # drop out. They are committed under docs/ for the README, so only `make illustrations`
    # builds them.
    first_variant = next(iter(design_variants.values()))
    for view in ("assembly", "layout"):
        out = f"docs/{design.stem}-{view}.png"
        illustrations.append(out)
        rule(out, deps,
             [openscad, "--hardwarnings", "-q", "--render", "-o", out, *variant_args(first_variant),
              "-D", f'part="{view}"', "--camera=0,0,0,60,0,25,0", "--viewall", "--autocenter",
              "--imgsize=2400,1600", str(design)],
             # --viewall leaves a wide margin; trim it and pad evenly in the background colour.
             ["mogrify", "-trim", "+repage", "-bordercolor", "#ffffe5", "-border", "60", out])

print("EXPORTS := " + " ".join(exports))
print("CHECKS := " + " ".join(checks))
print()
print("ILLUSTRATIONS := " + " ".join(illustrations))
