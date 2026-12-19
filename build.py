"""Build the BIDV lecture decks and the instructor's manual into out/.

For each module deck:
  module-N-present.pdf    dark, every reveal on its own page, for projecting
  module-N-softcopy.pdf   dark, one page per slide, for submission
  module-N-print.pdf      light, one page per slide, for printing
and manual.pdf.

Needs the `typst` CLI (0.15+). Run from anywhere: `python build.py`.
"""

import pathlib
import subprocess

ROOT = pathlib.Path(__file__).resolve().parent
OUT = ROOT / "out"
MODULES = ["module-1", "module-2", "module-3", "module-4", "module-5", "module-6"]
VERSIONS = {
    "present": {"variant": "dark", "handout": "false"},
    "softcopy": {"variant": "dark", "handout": "true"},
    "print": {"variant": "light", "handout": "true"},
}


def typst(source, target, inputs=None):
    args = ["typst", "compile", "--root", str(ROOT)]
    for key, value in (inputs or {}).items():
        args += ["--input", f"{key}={value}"]
    subprocess.run([*args, str(ROOT / source), str(OUT / target)], check=True)
    print(target)


def main():
    OUT.mkdir(exist_ok=True)
    for module in MODULES:
        for name, inputs in VERSIONS.items():
            typst(f"{module}.typ", f"{module}-{name}.pdf", inputs)
    typst("manual.typ", "manual.pdf")


if __name__ == "__main__":
    main()
