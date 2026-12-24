# /// script
# requires-python = ">=3.11"
# dependencies = ["zxing-cpp==3.2.1", "Pillow==13.0.0", "pikepdf==10.18.4"]
# ///
"""Build the A5 press files from the proofed text, artwork and foil vectors."""

import argparse
import base64
import hashlib
import itertools
import json
import os
import re
import subprocess
import tempfile
from datetime import date
from pathlib import Path

import pikepdf
import zxingcpp
from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
SOURCES = ROOT / "work/publishing/hardcover/print"
LAYOUT = ROOT / "export/hardcover"
PROFILE_SHA256 = "da2b9b593e27cba2563cbc8596071c5c8f2395d3dbb4434538bac2bc9d58ce77"
DEFAULT_PROFILE = "/Applications/Affinity.app/Contents/Resources/CoatedFOGRA39.icc"
FOIL = "Sacred-Struggle-foil-mask.pdf"
COVER = "Sacred-Struggle-colour-cover-FOGRA39.pdf"
INK = ["-sColorConversionStrategy=Gray", "-dProcessColorModel=/DeviceGray", "-dOverrideICC"]


def run(*args: str | Path) -> str:
    return subprocess.run(args, cwd=ROOT, check=True, stdout=subprocess.PIPE, text=True).stdout


def compile_pdf_or_svg(source: Path, dest: Path, *params: str) -> None:
    run("typst", "compile", "--root", ROOT, "--ignore-system-fonts",
        "--font-path", LAYOUT / "fonts", "--font-path", ROOT / "export/fonts",
        *params, source, dest)


def pdfwrite(source: Path, dest: Path, *options: str) -> None:
    run("gs", "-q", "-dBATCH", "-dNOPAUSE", "-sDEVICE=pdfwrite", *options,
        f"-sOutputFile={dest}", source)


def root_path(path: Path) -> str:
    """Typst resolves leading slashes from the project root."""
    return "/" + path.relative_to(ROOT).as_posix()


def wrap_art(art: Path, target: Path) -> None:
    compile_pdf_or_svg(LAYOUT / "sheet.typ", target, "--input", f"art={root_path(art)}")


def jpeg_data(name: str) -> str:
    return "data:image/jpeg;base64," + base64.b64encode((SOURCES / "artwork" / name).read_bytes()).decode("ascii")


def check_isbn(isbn: str) -> str:
    digits = isbn.replace("-", "")
    if not re.fullmatch(r"97[89][0-9]{10}", digits):
        raise ValueError("Supply the issued ISBN-13 in digits, optionally with its official hyphens.")
    checksum = sum(int(d) * (1 if i % 2 == 0 else 3) for i, d in enumerate(digits))
    if checksum % 10 or digits == "9789083807805":
        raise ValueError("Supply the assigned hardcover ISBN with its correct check digit.")
    return digits


def parse_arguments() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--profile", type=Path, default=os.environ.get("FOGRA39_PROFILE", DEFAULT_PROFILE))
    parser.add_argument("--isbn", help="Assigned hardcover ISBN, optionally with official hyphenation")
    parser.add_argument("--depot", help="Confirmed legal deposit number from the publisher's register")
    parser.add_argument("--date", type=date.fromisoformat, help="Date for the production version line (YYYY-MM-DD)")
    parser.add_argument("--revised-interior", action="store_true",
                        help="Build only the wider-margin A5 interior for review, without the 176-page case.")
    args = parser.parse_args()
    if any([args.isbn, args.depot, args.date]):
        if not all([args.isbn, args.depot, args.date]):
            parser.error("Production requires --isbn, --depot and --date together.")
        check_isbn(args.isbn)
        if not re.fullmatch(r"D/[0-9]{4}/16522/[0-9]+", args.depot) or args.depot == "D/2026/16522/01":
            parser.error("Supply Kalon's hardcover legal deposit number from the publisher's register.")
    if args.revised_interior:
        return args
    if not args.profile.is_file() or hashlib.sha256(args.profile.read_bytes()).hexdigest() != PROFILE_SHA256:
        parser.error(f"Set --profile or FOGRA39_PROFILE to CoatedFOGRA39.icc, SHA-256 {PROFILE_SHA256}.")
    return args


def add_barcode(tmp: Path, isbn: str, digits: str) -> None:
    symbol = zxingcpp.create_barcode(digits, zxingcpp.BarcodeFormat.EAN13)
    # Read the encoder's modules, including its quiet zones and extended guard bars.
    bitmap = Image.fromarray(symbol.to_image(add_quiet_zones=True)).convert("L")
    heights = [sum(bitmap.getpixel((x, y)) == 0 for y in range(bitmap.height)) for x in range(bitmap.width)]
    bars = []
    x = 0
    for height, columns in itertools.groupby(heights):
        width = sum(1 for _ in columns)
        if height:
            bars.append({"x": x, "width": width, "height": height})
        x += width
    data = {"width": bitmap.width, "height": bitmap.height, "bars": bars}
    (tmp / "modules.json").write_text(json.dumps(data))
    compile_pdf_or_svg(LAYOUT / "barcode.typ", tmp / "panel.pdf", "--no-pdf-tags",
                       "--input", f"isbn={isbn}", "--input", f"digits={digits}",
                       "--input", f"modules={root_path(tmp / 'modules.json')}")
    # Overlay after colour conversion so the bars stay on the black plate.
    with pikepdf.open(tmp / COVER) as cover, pikepdf.open(tmp / "panel.pdf") as panel:
        cover.pages[0].add_overlay(panel.pages[0])
        cover.save(tmp / "cover-with-barcode.pdf")
    (tmp / "cover-with-barcode.pdf").replace(tmp / COVER)


def check_barcode_inks_and_value(tmp: Path, digits: str) -> None:
    dpi = 300
    run("gs", "-q", "-dBATCH", "-dNOPAUSE", "-sDEVICE=tiff32nc", f"-r{dpi}",
        f"-sOutputFile={tmp / 'scan.tif'}", tmp / COVER)
    with Image.open(tmp / "scan.tif") as sheet:
        # Sample across the full width of the bars, clear of the type and guards.
        bounds = tuple(round(mm * dpi / 25.4) for mm in (109, 197, 148, 214))
        colours = set(sheet.crop(bounds).get_flattened_data())
        if colours != {(0, 0, 0, 0), (0, 0, 0, 255)}:
            raise ValueError("The barcode must print with 100% black ink on white paper.")
        codes = zxingcpp.read_barcodes(sheet.convert("RGB"), formats=zxingcpp.BarcodeFormat.EAN13)
        if [code.text for code in codes] != [digits]:
            raise ValueError("The colour PDF must decode to exactly one matching hardcover ISBN.")


def rebuild() -> None:
    args = parse_arguments()
    edition = "production" if args.isbn else "proof"
    dest = ROOT / "dist-book/hardcover/rebuilt" / edition
    if args.revised_interior:
        dest = dest / "revised-margins"
    dest.mkdir(parents=True, exist_ok=True)
    interior_name = f"Sacred-Struggle-A5-interior-{edition}.pdf"
    with tempfile.TemporaryDirectory(dir=dest) as scratch:
        tmp = Path(scratch)
        flags = ["--input", "print=true", "--input", "binding=hardcover"]
        if args.revised_interior:
            flags += ["--input", "revised-margins=true"]
        if args.isbn:
            flags += ["--input", f"isbn={args.isbn}", "--input", f"depot={args.depot}",
                      "--input", f"version={args.date} · 060dd4c"]
        compile_pdf_or_svg(SOURCES / "interior.typ", tmp / "interior.pdf", "--no-pdf-tags", *flags)
        pdfwrite(tmp / "interior.pdf", tmp / interior_name, "-dCompatibilityLevel=1.4", *INK,
                 "-dAutoFilterGrayImages=false", "-dGrayImageFilter=/FlateEncode", "-dDownsampleGrayImages=false")

        with pikepdf.open(tmp / interior_name) as interior:
            pages = len(interior.pages)
        if args.revised_interior:
            target = dest / f"Sacred-Struggle-A5-{edition}-{pages}p.pdf"
            (tmp / interior_name).replace(target)
            print(f"Built {target.relative_to(ROOT)}. Confirm the case drawing before printing.")
            return
        if pages != 176:
            raise ValueError("The page count changed. Obtain a matching case drawing before preparing print files.")

        compile_pdf_or_svg(LAYOUT / "lettering.typ", tmp / "lettering.svg")
        lettering = (tmp / "lettering.svg").read_text()
        # A nested SVG uses the outer sheet's mm grid. Typst exports its own viewBox in points.
        lettering = re.sub(r"<svg\b[^>]*>", '<svg width="349" height="246" viewBox="0 0 989.291338583 697.322834646">', lettering, count=1)
        cover = (LAYOUT / "case.svg").read_text().replace("back.jpg", jpeg_data("back.jpg")).replace("front.jpg", jpeg_data("front.jpg")).replace("<!-- lettering -->", lettering)
        (tmp / "colour.svg").write_text(cover)
        wrap_art(tmp / "colour.svg", tmp / "colour-rgb.pdf")
        profile = args.profile.resolve()
        pdfwrite(tmp / "colour-rgb.pdf", tmp / COVER, f"--permit-file-read={profile}",
                 "-sColorConversionStrategy=CMYK", "-dProcessColorModel=/DeviceCMYK",
                 f"-sOutputICCProfile={profile}", "-dDownsampleColorImages=false")

        wrap_art(SOURCES / "artwork/foil-mask.svg", tmp / "foil.pdf")
        pdfwrite(tmp / "foil.pdf", tmp / FOIL, "-dCompatibilityLevel=1.4", *INK)
        if args.isbn:
            digits = check_isbn(args.isbn)
            add_barcode(tmp, args.isbn, digits)
            check_barcode_inks_and_value(tmp, digits)
        for name in [interior_name, COVER, FOIL]:
            (tmp / name).replace(dest / name)
    print(f"Built {edition} files in {dest.relative_to(ROOT)}.")


if __name__ == "__main__":
    rebuild()
