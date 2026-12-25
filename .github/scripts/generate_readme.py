
from pathlib import Path
from collections import Counter
from urllib.parse import quote
from xml.sax.saxutils import escape

from generate_catalog import load_cache, collect_problems

ROOT = Path(__file__).resolve().parents[2]
ASSETS = ROOT / "Assets"
README = ROOT / "README.md"

DIFFICULTIES = ("Easy", "Medium", "Hard", "Unknown")

COLORS = {
    "Easy": "#2cbb91",
    "Medium": "#ffc01e",
    "Hard": "#ef4743",
    "Unknown": "#8b949e",
}

THEMES = {
    "light": {
        "background": "#ffffff",
        "border": "#d0d7de",
        "text": "#24292f",
        "secondary": "#57606a",
        "track": "#eaeef2",
    },
    "dark": {
        "background": "#0d1117",
        "border": "#30363d",
        "text": "#e6edf3",
        "secondary": "#8b949e",
        "track": "#21262d",
    },
}


def get_statistics(problems):
    unique = {}

    for problem in problems:
        unique[problem["slug"]] = problem

    counts = Counter(
        problem["difficulty"]
        for problem in unique.values()
    )

    return len(unique), counts


def generate_svg(total, counts, theme_name):
    theme = THEMES[theme_name]

    width = 640
    height = 150

    metrics = [
        ("Total", total, theme["text"]),
        ("Easy", counts["Easy"], COLORS["Easy"]),
        ("Medium", counts["Medium"], COLORS["Medium"]),
        ("Hard", counts["Hard"], COLORS["Hard"]),
    ]

    if counts["Unknown"]:
        metrics.append(
            ("Unknown", counts["Unknown"], COLORS["Unknown"])
        )

    column_width = width / len(metrics)

    elements = [
        f'<svg xmlns="http://www.w3.org/2000/svg" '
        f'width="{width}" height="{height}" '
        f'viewBox="0 0 {width} {height}" '
        f'role="img" aria-label="LeetCode statistics">',
        '<style>',
        'text { font-family: -apple-system, BlinkMacSystemFont, '
        'Segoe UI, Helvetica, Arial, sans-serif; }',
        '</style>',
        f'<rect x="0.5" y="0.5" width="{width - 1}" '
        f'height="{height - 1}" rx="12" '
        f'fill="{theme["background"]}" '
        f'stroke="{theme["border"]}"/>',
    ]

    for index, (label, value, color) in enumerate(metrics):
        x = column_width * index + column_width / 2

        elements.extend([
            f'<text x="{x}" y="57" text-anchor="middle" '
            f'font-size="32" font-weight="700" '
            f'fill="{color}">{value}</text>',

            f'<text x="{x}" y="84" text-anchor="middle" '
            f'font-size="14" '
            f'fill="{theme["secondary"]}">'
            f'{escape(label)}</text>',
        ])

    bar_x = 24
    bar_y = 112
    bar_width = width - 48
    bar_height = 8

    elements.extend([
        '<defs>',
        '<clipPath id="progress">',
        f'<rect x="{bar_x}" y="{bar_y}" '
        f'width="{bar_width}" height="{bar_height}" rx="4"/>',
        '</clipPath>',
        '</defs>',

        f'<rect x="{bar_x}" y="{bar_y}" '
        f'width="{bar_width}" height="{bar_height}" '
        f'rx="4" fill="{theme["track"]}"/>',

        '<g clip-path="url(#progress)">',
    ])

    current_x = bar_x

    if total:
        for difficulty in DIFFICULTIES:
            count = counts[difficulty]

            if not count:
                continue

            segment_width = bar_width * count / total

            elements.append(
                f'<rect x="{current_x:.3f}" y="{bar_y}" '
                f'width="{segment_width:.3f}" '
                f'height="{bar_height}" '
                f'fill="{COLORS[difficulty]}"/>'
            )

            current_x += segment_width

    elements.extend(["</g>", "</svg>"])

    ASSETS.mkdir(parents=True, exist_ok=True)

    path = ASSETS / f"statistics-{theme_name}.svg"

    path.write_text(
        "\n".join(elements) + "\n",
        encoding="utf-8",
    )


def generate_readme(problems, total, counts):
    languages = sorted({
        problem["language"]
        for problem in problems
    })

    language_label = quote(", ".join(languages), safe="")

    language_color = (
        "F05138" if languages == ["Swift"] else "0969DA"
    )

    lines = [
        "# LeetCode",
        "",
        "My LeetCode solutions in Swift, focused on "
        "performance and memory efficiency.",
        "",
        f"![Languages](https://img.shields.io/badge/"
        f"Language-{language_label}-{language_color}"
        f"?style=flat-square)",
        f"![Solutions](https://img.shields.io/badge/"
        f"Solutions-{len(problems)}-238636?style=flat-square)",
        "[![LeetCode Sync](https://github.com/"
        "AntonPavloviOS/LeetCode/actions/workflows/"
        "leetcode-sync.yml/badge.svg)]"
        "(https://github.com/AntonPavloviOS/LeetCode/"
        "actions/workflows/leetcode-sync.yml)",
        "",
        "## Statistics",
        "",
        "<picture>",
        '  <source media="(prefers-color-scheme: dark)" '
        'srcset="Assets/statistics-dark.svg">',
        '  <source media="(prefers-color-scheme: light)" '
        'srcset="Assets/statistics-light.svg">',
        '  <img alt="LeetCode statistics" '
        'src="Assets/statistics-light.svg" width="640">',
        "</picture>",
        "",
        "## Solutions",
        "",
    ]

    difficulties = ["Easy", "Medium", "Hard"]

    if counts["Unknown"]:
        difficulties.append("Unknown")

    headers = ["Language", *difficulties, "Total"]

    lines.append("| " + " | ".join(headers) + " |")
    lines.append(
        "| " + " | ".join(
            ["---"] + ["---:"] * (len(headers) - 1)
        ) + " |"
    )

    for language in languages:
        items = [
            problem for problem in problems
            if problem["language"] == language
        ]

        language_counts = Counter(
            problem["difficulty"] for problem in items
        )

        cells = [language]

        for difficulty in difficulties:
            count = language_counts[difficulty]

            if count:
                path = quote(
                    f"Catalog/{language}/{difficulty}.md",
                    safe="/",
                )

                cells.append(f"[{count}]({path})")
            else:
                cells.append("0")

        cells.append(f"**{len(items)}**")

        lines.append("| " + " | ".join(cells) + " |")

    lines.extend([
        "",
        "## LeetCode Profile",
        "",
        "[Anton12011](https://leetcode.com/u/Anton12011/)",
        "",
        "---",
        "",
        "Automatically synchronized with LeetCode "
        "via GitHub Actions.",
        "",
    ])

    README.write_text(
        "\n".join(lines),
        encoding="utf-8",
    )


def main():
    cache = load_cache()
    problems = collect_problems(cache)

    total, counts = get_statistics(problems)

    for theme in THEMES:
        generate_svg(total, counts, theme)

    generate_readme(problems, total, counts)

    print("README generated successfully.")
    print("Light and dark statistics cards generated.")
    print(f"Unique problems: {total}")
    print(f"Total solutions: {len(problems)}")


if __name__ == "__main__":
    main()
