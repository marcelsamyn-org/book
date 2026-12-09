# A5 foil hardcover print files

The three PDFs in [frozen](frozen/) are the exact files Marcel sent to Boekdrukken for the finished proof. The printer confirmed its file check on 9 December 2026. These files preserve what the printer received, including “Hardcover proof” on the copyright page. Use the production build below for the sale edition once the identifiers are confirmed.

## Restore the sent files

A checkout includes the PDFs and the [SHA-256 manifest](frozen/SHA256SUMS). Verify them before resupplying the proof.

```sh
(cd work/publishing/hardcover/print/frozen && shasum -a 256 -c SHA256SUMS)
```

| PDF | Printer operation | Sheet |
| --- | --- | --- |
| Sacred-Struggle-A5-interior-proof.pdf | Black-and-white interior | 176 single pages, each 148 × 210 mm |
| Sacred-Struggle-colour-cover-FOGRA39.pdf | Full-colour print and matte laminate | 349 × 246 mm, one spread |
| Sacred-Struggle-foil-mask.pdf | Brass stamp, glossy gold 428 on the front | 349 × 246 mm, one vector spread. Black shapes receive foil. |

The case uses two 144 × 216 mm boards, an 8 mm hinge on each side of the 15 mm spine, and 15 mm turn-ins on all four sides. The front board runs from x = 190 to 334 mm and y = 15 to 231 mm, measured from the top left. The foil footprint is approximately 135.2 × 106.0 mm within the quoted 150 × 120 mm die. Recheck the printer’s drawing if the stock, binding or page count changes.

## Rebuild and compare the proof

Install Bun, uv, Typst, Ghostscript and Poppler with their command-line tools on PATH. The proof was checked with Typst 0.15.1, Ghostscript 10.07.1 and Poppler 26.08.0. The Python script declares its barcode and image libraries inline. uv installs those pinned versions. Typst uses the bundled fonts.

Ghostscript needs the same licensed Coated FOGRA39 ICC profile that produced the sent cover. On a Mac with Affinity installed, the script checks its default profile path. On other installations, set `FOGRA39_PROFILE` to your own copy of `CoatedFOGRA39.icc`. The required file has SHA-256 `da2b9b593e27cba2563cbc8596071c5c8f2395d3dbb4434538bac2bc9d58ce77`. The profile remains external to this public repository.

From the repository root:

```sh
bun run hardcover:print
bun run hardcover:verify
```

The three new files go in `dist-book/hardcover/rebuilt/proof/`. The comparison checks the archived file hashes, then renders and compares every interior page at 100 dpi and both cover sheets at 180 dpi. PDF identifiers and creation timestamps can differ on a new build. The frozen originals preserve the exact bytes.

## Prepare the publication files

Use the ISBN assigned to the hardcover, its confirmed KBR legal deposit number and the desired version date. In the following command, the three shell variables stand for those confirmed values.

```sh
bun run hardcover:print --isbn "$HARDCOVER_ISBN" --depot "$HARDCOVER_DEPOT" --date "$HARDCOVER_BUILD_DATE"
```

The date uses YYYY-MM-DD. The build writes to `dist-book/hardcover/rebuilt/production/`. It substitutes the hardcover ISBN and legal deposit number for the proof wording on page 2. The colour cover carries the ISBN and its EAN-13 in a white panel at the lower right of the back board. The barcode uses only the black plate. The build renders the finished CMYK sheet at 300 dpi, checks the bars for 100% black ink and scans the number. It also checks the interior page count against the printer’s drawing. Inspect the pages, colour cover, foil alignment and barcode at print size before sending an updated edition.

## Edit the design

- [interior.typ](interior.typ) is the typeset snapshot of manuscript blob `060dd4cf1a7c78949f7f98e3d2d66ebc031e9443` used for the proof. It keeps the Pandoc and Chicago citation output from that edition. [Interior images](interior-images/) contains its four grayscale plates. The layout and exhibits share [book-style.typ](../../../../export/book-style.typ) with the other editions. The proof version is dated 3 December 2026.
- [Case artwork](artwork/) contains the final retouched front, back and editable foil paths. The printed crack retains its texture. The fine circuits are carried by the separate mask. All panels, including hinge and turn-in artwork, are already in the two JPEGs. Use [case.svg](../../../../export/hardcover/case.svg) for their sheet positions and spine colour.
- [lettering.typ](../../../../export/hardcover/lettering.typ) controls the editable front, spine and back text. [barcode.typ](../../../../export/hardcover/barcode.typ) places the barcode and labels after the cover colour conversion. It reads the shared book metadata and approved back copy. The two Lora variable fonts and two IBM Plex Bold fonts under [hardcover/fonts](../../../../export/hardcover/fonts/) supplement [the shared fonts and their OFL licenses](../../../../export/fonts/).
- The paperback reuses the manuscript and has its own printer geometry, approved assets and ISBN. Its restoration and build instructions are in the [publishing index](../../README.md).
