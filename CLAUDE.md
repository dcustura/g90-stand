# OpenSCAD Project

Parametric 3D-printable Designs in OpenSCAD. Speak the vocabulary in `GLOSSARY.md` (Design, Part, Counterpart, Assembly, Layout, Test Piece, Variant, Export...).

## Building

`make` renders every Export into `build/` (gitignored): each Design's Layout and each Test Piece, once per Variant, as `build/<design>-<variant>[-<test-piece>].3mf`. It also runs each Variant's collision check, leaving an empty `build/<design>-<variant>.collisions` when it passes. `make FORMAT=stl` gives STL; `make clean` removes `build/`. `tools/exports.py` generates the rules. Renders run in parallel, one per core; `make -j1` runs them one at a time.

`make illustrations` renders each Design's two Illustrations to `docs/<design>-assembly.png` and `docs/<design>-layout.png` (committed, shown in the README): the Assembly and the Layout of its first Variant, fully rendered so Counterparts drop out, then trimmed with ImageMagick. It is not part of the default `make`.

Plates (slicer projects) and sliced files stay outside the Project; `.gitignore` keeps them out.

## Design rules

Every `<design>.scad` in the Project root follows `design.scad`:

- A `part` Parameter selects the view: `assembly` (default, for review), `layout` (what `make` exports), each Part by name, and `test_<name>` per Test Piece. `part = "manifest"` echoes `test_pieces`, which `make` reads.
- `test_pieces` in `[Hidden]` lists every Test Piece name; keep it in step with the `part` dropdown.
- A Test Piece is an `intersection()` of real Part geometry with a bounding box, so it always matches the Part it tests.
- Every `linear_extrude`/`rotate_extrude` takes `convexity = convexity` (a `[Hidden]` value, 20 by default), so the preview draws concave Profiles and holes without see-through patches.
- Counterparts are `%` stand-ins, drawn only in the Assembly.
- `part = "collisions"` intersects the Parts, in their Assembly positions, with every Counterpart and Keep-out Zone. It must render empty, and `make` fails any Variant where it doesn't.
- A `section` Parameter cuts the Assembly open to review Fit inside it.
- Customizer sections group the Parameters; derived values sit under `/* [Hidden] */`.
- Design rules (Fit ranges, minimum gaps to Counterparts) are `assert`s.
- Variants live in `<design>.json`, saved from the Customizer.

## Checking a Design

Checks are ephemeral: render to `build/check/`, look, and commit nothing from them. After changing a Design, loop over every Variant in its `<design>.json` (or the defaults, if it has none):

1. `make`: renders `layout` and every `test_<name>` with `--hardwarnings`, and checks that `collisions` renders empty; a failed `assert`, any warning or any overlap is a failure.
2. Render the Assembly to PNG, whole and with `section`, and look at it: Parts mate, Fit gaps are present, nothing collides with a Counterpart. Render a Test Piece or the Layout the same way when its shape changed.

```sh
mkdir -p build/check
D=design; V='60x40 board'   # one Design, one Variant
openscad --hardwarnings -o "build/check/$D-assembly.png" -p $D.json -P "$V" \
  -D 'part="assembly"' --viewall --autocenter --imgsize=800,600 $D.scad
openscad --hardwarnings -o "build/check/$D-section.png" -p $D.json -P "$V" \
  -D 'part="assembly"' -D 'section=true' --camera=0,0,0,90,0,0,0 --projection=o \
  --viewall --autocenter --imgsize=800,600 $D.scad
```

When a Part's shape changed, also run `make illustrations`, look at `docs/<design>-*.png`, and commit it with the change.

The check is done when `make` passes and you have looked at the Assembly images of every Variant of every changed Design.

## Libraries

Libraries (e.g. BOSL2) are chosen per Project and added as git submodules in the Project root: `git submodule add https://github.com/BelfrySCAD/BOSL2.git`, then `include <BOSL2/std.scad>`.

## Agent skills

### Issue tracker

Issues are tracked as local markdown files under `.scratch/<feature>/`. See `docs/agents/issue-tracker.md`.

### Triage labels

Default canonical labels (needs-triage, needs-info, ready-for-agent, ready-for-human, wontfix), recorded as a `Status:` line in each issue file. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.
