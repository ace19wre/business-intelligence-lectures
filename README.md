# AIDLC7041 Business Intelligence

Lecture decks and an instructor's manual for AIDLC7041 Business Intelligence
(KJSIT, 3 credits, 42 hours), written in [Typst](https://typst.app).

- **41 one-hour lectures** in six modules, all following one fictional Indian
  case: *Kettle & Kulhad*, a chain of 40 chai cafés in Mumbai and Pune.
- **Instructor's manual** (about 160 A4 pages): lesson plans, check answers,
  activity answers, reading lists and a table mapping each syllabus item to
  the slides that cover it.
- **WhatsApp texts** for every class activity (`whatsapp/`), ready to paste
  into a class group.

| Module | Lectures | Topic |
|---|---|---|
| 1 | L1–L6 | Decision support systems and BI |
| 2 | L7–L13 | Modelling in BI |
| 3 | L14–L20 | Reporting and authoring |
| 4 | L21–L27 | Data preparation |
| 5 | L28–L34 | Machine learning in the BI process |
| 6 | L35–L41 | BI applications and course conclusion |

## Download

The built PDFs are attached to the GitHub release, not stored in the repository:
each module as `-present` (dark, with reveals), `-softcopy` (dark, one page per
slide) and `-print` (light), the manual, and all six dark softcopies merged.

## Build

Needs the `typst` CLI (0.15+), Python 3, and the fonts listed in `NOTICE`.

```bash
python build.py
```

The PDFs go to `out/`. Typst downloads the packages (touying, fletcher, lilaq,
typart) on the first build. The "Font Awesome 7 Free" warning from typart is harmless.

## Layout

```
deck.typ            shared imports, course details, build switches
module-1.typ ...    one file per module; each includes its lectures
lectures/lNN.typ    one file per lecture
manual.typ          the instructor's manual; includes manual/*.typ
whatsapp/           activity texts
plan/outline.md     the course outline
kjsit/              the KJSIT Charcoal theme (see kjsit/README.md)
sources/            SOURCES.txt: the books and guides used, with ISBNs
```

## Sources

The textbooks and guides behind each lecture are listed with their ISBNs in
[`sources/SOURCES.txt`](sources/SOURCES.txt). The books are not included.

## Licence

Apache License 2.0: see [`LICENSE`](LICENSE). [`NOTICE`](NOTICE) covers the
third-party packages (typart is GPL-2.0), the fonts, and the KJSIT and Somaiya
logos, which are not covered by this licence.
