"""Verify the frozen printer files and compare the rebuilt proof page by page."""

from hashlib import sha256
from pathlib import Path
from subprocess import run
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parents[2]
FROZEN = ROOT / "work/publishing/hardcover/print/frozen"
REBUILT = ROOT / "dist-book/hardcover/rebuilt/proof"


def verify() -> None:
    for line in (FROZEN / "SHA256SUMS").read_text().splitlines():
        digest, name = line.split(maxsplit=1)
        reference = FROZEN / name
        if sha256(reference.read_bytes()).hexdigest() != digest:
            raise ValueError(f"{name}: frozen file checksum changed.")
        dpi = "100" if "interior" in name else "180"
        with TemporaryDirectory() as scratch:
            directory = Path(scratch)
            for label, pdf in [("frozen", reference), ("rebuilt", REBUILT / name)]:
                run(["pdftoppm", "-r", dpi, "-png", pdf, directory / label], check=True)
            pages = sorted(directory.glob("frozen-*.png"))
            results = sorted(directory.glob("rebuilt-*.png"))
            if not pages or len(pages) != len(results):
                raise ValueError(f"{name}: page count differs.")
            for page, result in zip(pages, results, strict=True):
                if page.read_bytes() != result.read_bytes():
                    raise ValueError(f"{name}: rendering differs on {result.stem}.")
            print(f"{name}: checksum verified; {len(pages)} rendered page(s) match at {dpi} dpi.")


if __name__ == "__main__":
    verify()
