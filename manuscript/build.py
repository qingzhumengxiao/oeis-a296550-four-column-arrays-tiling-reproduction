"""Build both papers with TeX Live, keeping TeX auxiliaries in tmp/pdfs."""

from pathlib import Path
import shutil
import subprocess


SOURCE = Path(__file__).resolve().parent
PROJECT = SOURCE.parent
OUTPUT = PROJECT / "output" / "pdf"


def build(engine, title):
    work = PROJECT / "tmp" / "pdfs" / title
    work.mkdir(parents=True, exist_ok=True)
    for source in SOURCE.glob("*.tex"):
        shutil.copyfile(source, work / source.name)

    for _ in range(2):
        process = subprocess.run(
            [engine, "-interaction=nonstopmode", "-halt-on-error", title + ".tex"],
            cwd=work,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
        )
        if process.returncode:
            raise RuntimeError(process.stdout.decode("utf-8", errors="replace")[-4500:])

    log = (work / (title + ".log")).read_text(encoding="utf-8", errors="replace")
    for line in log.splitlines():
        if "Overfull " in line or "Missing character" in line:
            print(line)
    OUTPUT.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(work / (title + ".pdf"), OUTPUT / (title + ".pdf"))
    print(f"Built {title}.pdf")


if __name__ == "__main__":
    build("pdflatex", "paper")
    build("xelatex", "report-zh")
