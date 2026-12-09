# Sacred Struggle hardcover

Boekdrukken checked the A5 files on 9 December 2026. A physical proof is the next production step. The [printer’s drawing](template-396428-3.pdf) specifies a 176-page book block and a 349 × 246 mm case. The [print guide](print/README.md) contains the three files sent, editable sources and commands for both the proof and sale edition.

## Price and print run

The proposed Belgian consumer price is **€49 including VAT**, with customer postage charged separately. This is a direct-sale recommendation. The paperback is €17.99. Reserve two copies of the hardcover for KBR. A run of 50 leaves 48 for readers, before gifts or replacements. Check the net proceeds against the printer’s invoice and any bookseller discount before offering trade terms.

## ISBN and publication

Boekenbank acknowledged the hardcover ISBN application on 9 December 2026. The assignment, publication date and retail price still need confirmation. Use the assigned hardcover ISBN on its copyright page, back-cover barcode and title record. The paperback ISBN is 9789083807805.

Confirm the calendar year of publication and enter the next sequence from the publisher’s register before printing the sale edition. For Kalon Solutions BV, KBR assigned publisher number **16522**. If the hardcover is the second publication of 2026, its number is **D/2026/16522/02**. If it is the first publication of 2027, use **D/2027/16522/01**. Check for intervening publications before assigning either number.

## Wettelijk Depot

The hardcover needs its own deposit because the binding and trim changed. Reserve two finished sale copies and send them to KBR within 15 working days of Belgian publication. The proof and paperback have separate records. [KBR deposit instructions](https://www.kbr.be/nl/wettelijk-depot/)

The following commands prepare the Dutch paper declaration. Run them from the repository root. The template supplies the representative, publisher, author, title, edition, digital availability and publisher number. Fill in the publisher’s contact details, confirmed price, publication year and remaining parts of the deposit number. Date and sign two copies when dispatching the two books. Use one KBR mailing label on the parcel and keep the delivery receipt privately. If the hardcover was declared online, use its existing declaration. [Official paper form](https://www.kbr.be/wp-content/uploads/2019/03/KBR_depotverklaring_niet-periodieke-publicatie.pdf)

```sh
mkdir -p dist-book/hardcover/depot
curl --fail --location https://www.kbr.be/wp-content/uploads/2019/03/KBR_depotverklaring_niet-periodieke-publicatie.pdf -o dist-book/hardcover/depot/kbr-form.pdf
printf '%s\n' 'dac0fb307219c00f8a1e5125ef429d43e34950629f3169c0c5f21f9733ca9de4  dist-book/hardcover/depot/kbr-form.pdf' | shasum -a 256 -c - &&
  typst compile --root . --font-path export/fonts work/publishing/hardcover/depot.typ dist-book/hardcover/depot/depotverklaring-hardcover.pdf
```

To include private contact details, pass `--input contact-file=/dist-book/hardcover/depot/contact.json` to Typst. The JSON object takes four string fields named `street`, `city`, `phone` and `email`.

Record the completed print month and actual deposit date in the [publication register](../print-register.csv). Add a numbered hardcover entry once the year and sequence are confirmed. Keep the signature, address, labels and postal receipts outside Git. [KBR register rules](https://www.kbr.be/nl/wettelijk-depot/koninklijk-besluit-van-31-december-1965/)
