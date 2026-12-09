# IngramSpark paperback, 7 November 2026

Use the two PDFs in the [November print archive](https://github.com/marcelsamyn-org/book/releases/download/v1.0.0/sacred-struggle-paperback-2026-11-07.zip) to reprint ISBN **9789083807805**. IngramSpark received this cover and interior together on 7 November 2026 and confirmed proof approval on 10 November. The book has 176 pages at 6 × 9 inches on Groundwood paper, with perfect binding and matte laminate. The 15 × 12 inch cover sheet uses the 11.227 mm spine and native ISBN barcode from the [printer template](../templates/9789083807805-groundwood-176p.pdf).

From the repository root, restore the approved PDFs to an ignored output directory and verify both against the tracked manifest.

```sh
out=dist-book/paperback/november
mkdir -p "$out"
gh release download v1.0.0 --repo marcelsamyn-org/book --pattern sacred-struggle-paperback-2026-11-07.zip --skip-existing --dir "$out" &&
  unzip -n "$out/sacred-struggle-paperback-2026-11-07.zip" -d "$out" &&
  (cd "$out" && shasum -a 256 -c ../../../work/publishing/paperback-revision/SHA256SUMS.txt)
```

 The files on the [v1.0.0 release](https://github.com/marcelsamyn-org/book/releases/tag/v1.0.0) preserve the earlier 28 October printing.

## Rebuild the cover

The cover build starts with the October production PDF. It replaces the two panel images using the original RGB artwork and a SWOP color conversion with a 238% ink limit. It also recolors the spine and matching navy fill. This reproduces the cover submitted on 5 November. The 7 November revision moves the two title lines down 8 mm and the two subtitle lines down 5 mm. The recipe checks both reconstructed PDFs against their submitted SHA-256 values.

Install [ArgyllCMS 3.5.0](https://www.argyllcms.com/downloadmac.html), LittleCMS 2, uv, the GitHub CLI and unzip. Put ArgyllCMS's `collink` on your PATH, or supply `--collink /path/to/collink` to the script. On macOS with Homebrew, set `export LCMS2_LIBRARY="$(brew --prefix little-cms2)/lib/liblcms2.dylib"`. Other platforms can use their installed LittleCMS 2 shared library.

From the repository root, extract the four source files into a new temporary directory and rebuild both covers there.

```sh
scratch=$(mktemp -d)
archive=sacred-struggle-publishing-v1.0.0.zip
gh release download v1.0.0 --repo marcelsamyn-org/book --pattern "$archive" --dir "$scratch" &&
  (cd "$scratch" && printf '%s  %s\n' 8bd04bbbfc744ed73d63a6c63ccc00056073e30463242cdedf41cf6bd6063853 "$archive" | shasum -a 256 -c -) &&
  unzip -q "$scratch/$archive" 'work/publishing/artwork-v1.0.0/*-print.png' \
    work/publishing/production-v1.0.0/default_cmyk.icc \
    work/publishing/production-v1.0.0/sacred-struggle-cover.pdf -d "$scratch" &&
  uv run work/publishing/paperback-revision/revise_cover.py "$scratch" "$scratch/rebuilt"
```

The included `sRGB.icm` is ArgyllCMS 3.5.0's public-domain sRGB profile by Graeme W. Gill, as stated in its copyright tag. The script builds the RGB-to-CMYK link locally from that file and the press profile in the verified October archive.

## Rebuild the interior for editing

The source revision is [e43274d](https://github.com/marcelsamyn-org/book/commit/e43274da0f0ed7a843aa65366a84045d4cd3506a). The printed reader stamp is **Version 2026-11-06 · 060dd4c**. The PDF identifies Typst 0.15.1 and Ghostscript 10.07.1. From the repository root, use a temporary source copy to preserve the historical reader stamp. The ordinary export records the current date.

```sh
scratch=$(mktemp -d)
git archive e43274da0f0ed7a843aa65366a84045d4cd3506a | tar -xf - -C "$scratch"
cd "$scratch"
python3 - <<'PY'
from pathlib import Path
build = Path("export/build.ts")
code = build.read_text()
date = "new Date().toISOString().slice(0, 10)"
if code.count(date) != 1:
    raise ValueError("Unexpected reader-stamp source")
build.write_text(code.replace(date, '"2026-11-06"'))
PY
bun install --frozen-lockfile && bun run book:export
```

The output is `dist-book/sacred-struggle-interior.pdf`. Its three parts start on pages 9, 45 and 97. Use the archived interior when the printer needs the exact submitted bytes. A new export can assign new PDF creation times and document identifiers.

A clean build from this commit reproduced all 176 pages of the submitted interior. At 150 ppi, the concatenated grayscale pages from `pdftoppm -r 150 -gray -q` had SHA-256 `3edccc7df4ff7be82872cf8066a16d16d4a2151d482580053e1794627539d759` for both PDFs.

## Belgian catalogue

Boekenbank lists this edition as “Verschenen, printing-on-demand”, publication date 11 November 2026, ISBN 9789083807805, €17.99 including 6% VAT, 176 pages and D/2026/16522/01. The trade weight of 222 g is IngramSpark’s rounded estimate. The catalogue includes the approved back copy, a short English synopsis, Dutch subject terms and the v1.0.0 introduction PDF. [Boekenbank title record](https://www.boekenbank.be/titels/sacred-struggle/48a17a6d-55c9-42a9-971b-ddd93fa3885b)

To export catalogue images from the approved sheet, run these commands from the repository root. Coordinates use pixels at the specified resolution, inside the trim.

```sh
mkdir -p dist-book/paperback/boekenbank
cover=dist-book/paperback/november/sacred-struggle-cover-title-refined.pdf
pdftoppm -singlefile -r 144 -x 351 -y 18 -W 864 -H 1296 -jpeg -jpegopt quality=95 "$cover" dist-book/paperback/boekenbank/back
pdftoppm -singlefile -r 330 -x 2934 -y 41 -W 1980 -H 2970 -jpeg -jpegopt quality=98 "$cover" dist-book/paperback/boekenbank/front-print
```
