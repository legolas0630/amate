# Amate · Āmatl

**Buen contenido merece buen papel. Good content deserves good paper.**

Amate is a Windows-native document design system for AI agents. It turns a
topic, a research note or a rough draft into a polished PDF, PNG or editable
PowerPoint: resumes, one-pagers, long documents, letters, portfolios, slide
decks, equity reports, changelogs and social cards, plus deployable landing
pages.

It is a Windows-first adaptation of [Kami](https://github.com/tw93/Kami) (MIT)
by [Tw93](https://github.com/tw93), reimagined with a Mesoamerican visual
language instead of a Japanese one.

## Why "Amate"

*Āmatl* is paper in Nahuatl, and amate is the bark paper on which Aztec codices
were painted. The codices were made by *tlacuiloque*, scribe-painters who worked
in black and red ink (the pair the Mexica called *tlilli tlapalli*). Amate keeps
that idea: a warm paper ground, a cochineal-red accent and obsidian-black text,
with templates that read like well-set pages rather than default documents.

## Windows first

Amate runs natively on Windows: no WSL. The rendering stack is
[WeasyPrint](https://weasyprint.org/) on top of the MSYS2 GTK runtime
(Pango, Cairo, GDK-Pixbuf).

Requirements: Windows 10/11, and `uv` or Python 3.11+.

```powershell
# from the repository root
powershell -ExecutionPolicy Bypass -File setup-windows.ps1
```

The setup script installs MSYS2 + Pango when missing, creates `.venv` and
installs the Python dependencies. Then:

```bat
amate.cmd --help
amate.cmd resume-en
```

`amate.cmd` sets `AMATE_GTK_BIN` (default `C:\msys64\mingw64\bin`) and calls the
skill's `build.py` with the venv interpreter. `AMATE_GTK_BIN` can point at any
GTK runtime whose Pango is 1.44 or newer.

### The Windows fix

WeasyPrint loads Pango through cffi. Python 3.8+ no longer searches `PATH` for
an extension module's dependent DLLs, so on Windows the GTK `bin` directory has
to be registered with `os.add_dll_directory()` before importing WeasyPrint.
`scripts/shared.py::configure_weasyprint_runtime()` does exactly that, and also
prefers MSYS2's current Pango over the older standalone GTK3 runtime. That is
what makes the skill work outside WSL.

## Use

The skill lives in [`amate/`](amate/) and is read by agents such as Hermes,
Claude Code, Codex, Antigravity and OpenCode. Point your agent at it, or call
the CLI directly:

```bat
python amate\scripts\build.py resume-en       :: build one template
python amate\scripts\build.py --verify        :: build everything + font checks
python amate\scripts\build.py --deliver mydoc.html content.json
```

Agents trigger it from natural requests: *"make a one-pager for my startup"*,
*"hazme una hoja de vida"*, *"design a slide deck for my talk"*, *"turn this
research into a long doc"*.

## Layout

```
amate.cmd                 Windows launcher
setup-windows.ps1         GTK + venv + deps
requirements-windows.txt  Python dependencies
amate/                    the skill
  SKILL.md                agent instructions
  scripts/                build, render, lint, deliver, charts, math
  assets/templates/       document templates (EN / ES-ready / legacy CJK)
  assets/diagrams/        inline SVG diagram kit
  references/             design rules and per-template specs
```

## Credits and licenses

- Derived from [Kami](https://github.com/tw93/Kami), MIT, © Tw93. The original
  license is kept in [`amate/LICENSE`](amate/LICENSE).
- GTK runtime: MSYS2 project (LGPL/other upstream licenses).
- Fonts and audio assets keep their own notices; see `assets/fonts/`.

Legacy Chinese, Japanese and Korean templates are inherited from Kami. They
need extra CJK fonts (`scripts/ensure-fonts.sh`, Unix-only for now) and are not
the focus of this Windows build.

## License

MIT. See [`amate/LICENSE`](amate/LICENSE).
