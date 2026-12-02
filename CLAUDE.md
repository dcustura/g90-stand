# OpenSCAD Project

Parametric 3D-printable Designs in OpenSCAD. Speak the vocabulary in `GLOSSARY.md` (Design, Part, Counterpart, Assembly, Layout, Test Piece, Variant, Export...).

## Starting a new Project from this template

Copy the folder, `git init`, then rename `design.scad` and `design.json` together and replace the example geometry.

## Building

`make` renders every Export into `build/` (gitignored): each Design's Layout and each Test Piece, once per Variant, as `build/<design>-<variant>[-<test-piece>].3mf`. `make FORMAT=stl` gives STL. `tools/exports.py` generates the rules.

## Design rules

Every `<design>.scad` in the Project root follows `design.scad`:

- A `part` Parameter selects the view: `assembly` (default, for review), `layout` (what `make` exports), each Part by name, and `test_<name>` per Test Piece. `part = "manifest"` echoes `test_pieces`, which `make` reads.
- `test_pieces` in `[Hidden]` lists every Test Piece name; keep it in step with the `part` dropdown.
- A Test Piece is an `intersection()` of real Part geometry with a bounding box, so it always matches the Part it tests.
- Counterparts are `%` stand-ins, drawn only in the Assembly.
- A `section` Parameter cuts the Assembly open to review Fit inside it.
- Customizer sections group the Parameters; derived values sit under `/* [Hidden] */`.
- Design rules (Fit ranges, clearances against Counterparts) are `assert`s.
- Variants live in `<design>.json`, saved from the Customizer.

## Checking a Design

Checks are ephemeral: render to `build/check/`, look, and commit nothing from them. After changing a Design, for every Variant:

1. Render `layout` and every `test_<name>` with `--hardwarnings`; a failed `assert` or any warning is a failure.
2. Render the Assembly to PNG, whole and with `-D 'section=true'`, and look at it: Parts mate, Fit gaps are present, nothing collides with a Counterpart.

```sh
openscad --hardwarnings -o build/check/assembly.png -p design.json -P '<variant>' \
  -D 'part="assembly"' --viewall --autocenter --imgsize=800,600 design.scad
# section: add -D 'section=true' --camera=0,0,0,90,0,0,0 --projection=o
```

The check is done when every view renders clean for every Variant and you have looked at every Assembly image.

## Libraries

Libraries (e.g. BOSL2) are chosen per Project and added as git submodules in the Project root: `git submodule add https://github.com/BelfrySCAD/BOSL2.git`, then `include <BOSL2/std.scad>`.

## Agent skills

### Issue tracker

Issues are tracked as local markdown files under `.scratch/<feature>/`. See `docs/agents/issue-tracker.md`.

### Triage labels

Default canonical labels (needs-triage, needs-info, ready-for-agent, ready-for-human, wontfix), recorded as a `Status:` line in each issue file. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.
