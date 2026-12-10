# Sacred Struggle hardcover

Boekdrukken checked the A5 files on 9 December 2026. On 10 December the printer confirmed production of one bound proof, scheduled to ship on 23 December. A separate order will be needed for the sale copies. The [printer’s drawing](template-396428-3.pdf) specifies a 176-page book block and a 349 × 246 mm case. The [print guide](print/README.md) contains the three files sent, editable sources and commands for both the proof and sale edition.

## Price and print run

The approved Belgian consumer price is **€49 including VAT**, with customer postage charged separately. The paperback is €17.99. Reserve two copies of the hardcover for KBR. A run of 50 leaves 48 for readers, before gifts or replacements. Check the net proceeds against the printer’s invoice and any bookseller discount before offering trade terms.

## ISBN and publication

Meta4Books assigned **978-90-838078-1-2** (EAN-13 **9789083807812**) to the English hardback on 10 December 2026. The publisher plans to release it before the end of 2026. The exact release date is pending. The paperback ISBN is 9789083807805.

The publisher assigned **D/2026/16522/02** to the hardcover, the second publication in its 2026 register. Use this number on the copyright page. If the public release moves into 2027, review the register and the print files before authorizing the run.

## Boekenbank

On 10 December 2026 Boekenbank showed Marcel Samyn as the author, €49 as the Belgian consumer price and “Nog niet verschenen” as the hardcover’s status. The record includes the synopsis, back-cover text, front and back cover images, and the introduction from the v1.0.0 release. Update the availability and publication date when sale copies are released. [Hardcover listing](https://www.boekenbank.be/titels/sacred-struggle/abd4411d-8520-4836-abdd-4ef890adc0f4)

For the catalogue images, render the sale cover and foil mask at 254 dpi (10 pixels per millimetre). Crop each board to 1440 × 2160 pixels, starting at (150, 150) for the back and (1900, 150) for the front, measured from the top left. For the front preview, colour the foil areas RGB (205, 164, 92) before cropping. Use the separate foil mask PDF for printing.

## Wettelijk Depot

The hardcover needs its own deposit because the binding and trim changed. Reserve two finished sale copies and send them to KBR within 15 working days of Belgian publication. The proof and paperback have separate records. [KBR deposit instructions](https://www.kbr.be/nl/wettelijk-depot/)

The following commands prepare the Dutch paper declaration. Run them from the repository root. The template supplies the representative, publisher, author, title, edition, digital availability, approved price, publication year and complete deposit number. Fill in the publisher’s contact details. Date and sign two copies when dispatching the two books. Use one KBR mailing label on the parcel and keep the delivery receipt privately. If the hardcover was declared online, use its existing declaration. [Official paper form](https://www.kbr.be/wp-content/uploads/2019/03/KBR_depotverklaring_niet-periodieke-publicatie.pdf)

```sh
mkdir -p dist-book/hardcover/depot
curl --fail --location https://www.kbr.be/wp-content/uploads/2019/03/KBR_depotverklaring_niet-periodieke-publicatie.pdf -o dist-book/hardcover/depot/kbr-form.pdf
printf '%s\n' 'dac0fb307219c00f8a1e5125ef429d43e34950629f3169c0c5f21f9733ca9de4  dist-book/hardcover/depot/kbr-form.pdf' | shasum -a 256 -c - &&
  typst compile --root . --font-path export/fonts work/publishing/hardcover/depot.typ dist-book/hardcover/depot/depotverklaring-hardcover.pdf
```

To include private contact details, pass `--input contact-file=/dist-book/hardcover/depot/contact.json` to Typst. The JSON object takes four string fields named `street`, `city`, `phone` and `email`.

Record the completed print month and actual deposit date in the [publication register](../print-register.csv). Keep the signature, address, labels and postal receipts outside Git. [KBR register rules](https://www.kbr.be/nl/wettelijk-depot/koninklijk-besluit-van-31-december-1965/)
