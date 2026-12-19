import html
import pathlib
import sys
from urllib.parse import quote

OUT = pathlib.Path("out")

STYLE = """\
    body {
      max-width: 900px;
      margin: 2rem auto;
      padding: 0 1rem;
      font-family: system-ui, sans-serif;
      line-height: 1.5;
    }
    h1 { margin-bottom: 1rem; font-size: 1.4rem; }
    ul { list-style: none; padding-left: 0; }
    ul ul { padding-left: 1.25rem; }
    li { margin: 0.25rem 0; }
    a { text-decoration: none; }
    a:hover { text-decoration: underline; }
    summary { cursor: pointer; }
    summary::before { content: "[dir] "; color: gray; }
    summary.note::before { content: "[pdf] "; color: gray; }
    .file::before { content: "[pdf] "; color: gray; }
    @media (max-width: 600px) {
      body { margin: 1rem auto; font-size: 1.15rem; }
      h1 { font-size: 1.6rem; }
      li { margin: 0.9rem 0; }
    }"""


def link(pdf, cls=""):
    href = quote(pdf.relative_to(OUT).as_posix())
    cls_attr = f' class="{cls}"' if cls else ""
    return f'<a{cls_attr} href="{href}">{html.escape(pdf.stem)}</a>'


def note_pdf(d):
    """The note's own PDF (out/<dir>/<dir>.pdf), if this folder is a note."""
    p = d / f"{d.name}.pdf"
    return p if p.is_file() else None


def render_entry(sub):
    pdf = note_pdf(sub)
    has_children = any(p.is_dir() for p in sub.iterdir())

    if pdf and not has_children:
        return f"<li>{link(pdf, 'file')}</li>"

    if pdf:
        summary = f'<summary class="note">{link(pdf)}</summary>'
    else:
        summary = f"<summary>{html.escape(sub.name)}/</summary>"
    return f"<li><details>{summary}\n{render_dir(sub)}\n</details></li>"


def render_dir(d):
    own = note_pdf(d) if d != OUT else None
    entries = []
    for p in d.iterdir():
        if p.is_dir():
            entries.append((p.name.lower(), render_entry(p)))
        elif p.is_file() and p.suffix == ".pdf" and p != own:
            entries.append((p.name.lower(), f"<li>{link(p, 'file')}</li>"))
    entries.sort(key=lambda e: e[0])
    return "\n".join(["<ul>", *(markup for _, markup in entries), "</ul>"])


def main():
    if not OUT.is_dir():
        sys.exit("error: out/ does not exist (run make first)")
    page = "\n".join(
        [
            "<!doctype html>",
            "<html>",
            "<head>",
            '  <meta charset="utf-8">',
            '  <meta name="viewport" content="width=device-width, initial-scale=1">',
            "  <title>Notes</title>",
            "  <style>",
            STYLE,
            "  </style>",
            "</head>",
            "<body>",
            "  <h1>Notes</h1>",
            render_dir(OUT),
            "</body>",
            "</html>",
            "",
        ]
    )
    (OUT / "index.html").write_text(page, encoding="utf-8")
    print("generated out/index.html")


if __name__ == "__main__":
    main()
