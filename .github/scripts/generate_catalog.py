
import json
import re
import time
from pathlib import Path
from collections import defaultdict
from urllib.request import Request, urlopen

ROOT = Path(__file__).resolve().parents[2]
SOLUTIONS = ROOT / "Solutions"
CATALOG = ROOT / "Catalog"
CACHE = ROOT / ".github/data/problems.json"

API_URL = "https://leetcode.com/graphql/"

DIFFICULTIES = ("Easy", "Medium", "Hard", "Unknown")

LANGUAGES = {
    "swift": "Swift",
    "sql": "SQL",
    "py": "Python",
    "js": "JavaScript",
    "ts": "TypeScript",
    "java": "Java",
    "cpp": "C++",
    "c": "C",
    "cs": "CSharp",
    "go": "Go",
    "rs": "Rust",
    "kt": "Kotlin",
    "rb": "Ruby",
    "sh": "Shell",
    "php": "PHP",
    "scala": "Scala",
    "dart": "Dart",
}

QUERY = """
query ProblemDetails($slug: String!) {
    question(titleSlug: $slug) {
        questionFrontendId
        title
        titleSlug
        difficulty
        topicTags {
            name
            slug
        }
    }
}
"""


def load_cache():
    if CACHE.exists():
        return json.loads(CACHE.read_text(encoding="utf-8"))
    return {}


def save_cache(cache):
    CACHE.parent.mkdir(parents=True, exist_ok=True)
    CACHE.write_text(
        json.dumps(cache, indent=2, sort_keys=True, ensure_ascii=False)
        + "\n",
        encoding="utf-8",
    )


def fetch_problem(slug):
    payload = json.dumps({
        "query": QUERY,
        "variables": {"slug": slug},
    }).encode()

    request = Request(
        API_URL,
        data=payload,
        headers={
            "Content-Type": "application/json",
            "Referer": "https://leetcode.com",
            "User-Agent": "Mozilla/5.0",
        },
    )

    for attempt in range(3):
        try:
            with urlopen(request, timeout=30) as response:
                result = json.load(response)

            question = result.get("data", {}).get("question")

            if question:
                return question

        except Exception as error:
            print(f"Attempt {attempt + 1}: {slug}: {error}")

        time.sleep(2 ** attempt)

    return None


def collect_problems(cache):
    problems = []

    for folder in sorted(SOLUTIONS.iterdir()):
        if not folder.is_dir():
            continue

        match = re.match(r"^(\d+)-(.+)$", folder.name)

        if not match:
            continue

        number, slug = match.groups()

        files = sorted(folder.glob("solution.*"))

        if not files:
            continue

        if slug not in cache:
            print(f"Fetching metadata: {slug}")

            metadata = fetch_problem(slug)

            if metadata:
                cache[slug] = metadata
                save_cache(cache)

            time.sleep(0.5)

        metadata = cache.get(slug, {})

        difficulty = metadata.get("difficulty", "Unknown")

        if difficulty not in DIFFICULTIES:
            difficulty = "Unknown"

        for solution in files:
            extension = solution.suffix.lstrip(".")
            language = LANGUAGES.get(extension, extension.upper())

            problems.append({
                "id": metadata.get("questionFrontendId", number),
                "title": metadata.get(
                    "title", slug.replace("-", " ").title()
                ),
                "slug": metadata.get("titleSlug", slug),
                "difficulty": difficulty,
                "language": language,
                "folder": folder.name,
                "file": solution.name,
                "tags": [
                    tag["name"]
                    for tag in metadata.get("topicTags", [])
                ],
            })

    return sorted(problems, key=lambda p: int(p["id"])
                  if str(p["id"]).isdigit() else float("inf"))


def generate_catalog(problems):
    groups = defaultdict(list)

    for problem in problems:
        groups[
            problem["language"],
            problem["difficulty"]
        ].append(problem)

    for (language, difficulty), items in sorted(groups.items()):
        directory = CATALOG / language
        directory.mkdir(parents=True, exist_ok=True)

        lines = [
            f"# {language} - {difficulty}",
            "",
            f"**Solutions:** {len(items)}",
            "",
            "[Back to overview](../../README.md)",
            "",
            "| # | Problem | Topics | Solution |",
            "| --- | --- | --- | --- |",
        ]

        for item in items:
            url = f"https://leetcode.com/problems/{item['slug']}/"
            path = (
                f"../../Solutions/{item['folder']}/{item['file']}"
            )
            tags = ", ".join(item["tags"]) or "-"

            lines.append(
                f"| {item['id']} "
                f"| [{item['title']}]({url}) "
                f"| {tags} "
                f"| [View code]({path}) |"
            )

        (directory / f"{difficulty}.md").write_text(
            "\n".join(lines) + "\n",
            encoding="utf-8",
        )

    return groups


def main():
    cache = load_cache()
    problems = collect_problems(cache)

    save_cache(cache)
    groups = generate_catalog(problems)

    print("\nCatalog generated successfully.")
    print(f"Unique problems: {len({p['folder'] for p in problems})}")
    print(f"Total solutions: {len(problems)}")

    for (language, difficulty), items in sorted(groups.items()):
        print(f"{language} / {difficulty}: {len(items)}")


if __name__ == "__main__":
    main()
