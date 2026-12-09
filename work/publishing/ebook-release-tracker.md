# Sacred Struggle release and revision tracker

For the 7 November paperback revision and 9 December Boekenbank status, see the [print records](README.md#current-print-editions).

Release: **11 November 2026**. IngramSpark status last checked: **28 October 2026**; other stores last checked 27 October unless noted.

## v1.0.0 update in progress

The author supplied the final edition on 27 October. Use [the v1.0.0 checklist](v1.0.0-release-checklist.md) for the current per-store state. The setup log below records the earlier upload and must not be read as confirmation that a store received the new file.

- Final stamp: **Version 2026-10-27 · 060dd4c**, tagged `v1.0.0` at `ecd140a00889aa60867f388221e27ae7bb3f9d81`.
- Final print interior: **176 pages**, 6 × 9 inches; paperback ISBN and legal-deposit reference printed on copyright page.
- Final EPUB SHA-256: `bb215da95ad2ca9ae0597889ddcde53cedb54c086af405c32ce089d74e57568d`.
- Kobo: new file validated and update submitted; saved dates rechecked 11 November, pre-orders enabled.
- Google: final EPUB **version 2 processed successfully**; metadata page count saved as 176. The owner web reader now opens: final stamp, cover, introduction typography, TOC navigation, and Part 1 artwork verified. Preliminary account review can take **up to 30 days**, during which changes cannot go live. November 11 availability is at risk until approved.
- Kindle: final EPUB processed and sampled introduction checked in Previewer; author approved the agreement. Submission confirmation verified; bookshelf **Pre-order live — Updates in review**, scheduled November 11, 2026.
- Boekenbank: 176 pages, trim dimensions, and deposit reference saved and independently verified.
- IngramSpark: **submitted 28 October 2026**. Production cover and frozen 176-page interior both passed metadata/content validation with **no errors**. Complete Submission returned **Congratulations!**; a separate dashboard check shows **Creating Title Record**, submission date **28-OCT-26**, publication **11-NOV-26**, replacing Setup Incomplete. Provider says the digital proof arrives in **3–5 days**. Specs: ISBN 9789083807805, 6 × 9, Groundwood, matte, perfect bound, blank inside covers; 55% discount, no returns, EUR17.99 and saved local prices; publication/on-sale 11 November 2026. No further cover preparation is pending. Eproof review and distribution await provider processing. Evidence `evidence-v1.0.0/ingram-submitted.png`.
- Paperback artwork: approved wording and Real-ESRGAN art preserved. Final CMYK production cover in `production-v1.0.0/sacred-struggle-cover.pdf`, SHA-256 `e8f3dc83999a1fe1d2b60df130572d30a5698aff85d138b99d10cf50f6ac4c25`; 15 × 12 inch template sheet, native ISBN barcode, 11.227 mm spine, embedded fonts, 330–332 ppi. Maximum ink 238.4314%; full render/barcode inspected and fresh reviewer found no material defect.
- KBR: final reading PDF staged. Submission response reported success and document ID `22891981`; PDF upload returned digital document ID `22891983`. The form did not advance. An account-history read finds earlier record `22890602` with status Aangifte but no ISBN displayed. Final attachment completeness and possible duplicate records need verification; do not click Send again.
- Apple remains on hold.
- Author explicitly declined contacting KBR or Google support. Prepared messages remain unsent; do not send without a new instruction.

Use this file whenever the manuscript, cover, or metadata changes. A local export does not update any store. Mark each destination complete only after its saved upload and processing status are verified.

## Worklist and dependencies

- [ ] Apple Books: **on hold by author decision**. Kalon Solutions BV has no US EIN. Direct company publishing requires a US tax ID; the author declined preparing Draft2Digital for now. No Apple title or upload exists.
- [x] Create Google Play Books account and draft; complete book fields and upload the replaceable current EPUB and cover. EPUB processing now reports Success.
- [x] Set up Kobo Writing Life account and draft; complete book fields and upload the replaceable current EPUB and cover. Kobo EPUB validation passed.
- [x] Record store IDs, edit URLs, uploaded version, processing status, pre-order status, and final-file requirements for Google and Kobo; explicitly record Apple as deferred.
- [x] Verify Google and Kobo release dates, pricing, rights, categories, and DRM choices. Apple has no title settings because its setup is on hold.
- [x] Inspect the exact Kobo-downloaded EPUB locally, validate it, review saved settings, and submit Google/Kobo pre-orders under the author's explicit 27 October instruction.
- [x] Retry Google's web-reader preview after final version 2 processing: cover, final stamp, introduction, TOC navigation, and Part 1 artwork checked successfully.
- [ ] Verify public Google and Kobo listings after review. Owner Google preview access does not establish a public listing.

Account onboarding or agreements can block title setup. Ask the author for missing information and any required action-time agreement approval. Check each provider's revision window before replacing final files.

## Earlier upload (superseded by v1.0.0)

- Manuscript: `book.mdx`, blob `e07ebf24a823c03e0047fd149e155170416f74b6`.
- Earlier EPUB stamp: **Version 2026-10-26 · e07ebf2**. Superseded by the final edition listed above; the current manuscript no longer has this blob.
- EPUB: `dist-book/sacred-struggle.epub`.
- EPUB SHA-256: `6f1ec243773fdc45cf5469db3273e28fa8306606b245ed11ce2a2844447f4e07`.
- Cover: `dist-book/cover.jpg`.
- Cover SHA-256: `fe046202e2d56543a1006804184b973a381f3a846c2dc24e84e7a2b42bb2c1a0`.
- Shared metadata and approved description: [26 October setup record](2026-10-26-setup.md).
- Settings: English; Marcel Samyn; Kalon Solutions BV; worldwide rights; no DRM; lowest permitted paid prices consistent with the Kindle launch price where possible. Keep the paperback ISBN `9789083807805` out of the ebook identifier field. No KDP Select.

## Every destination that needs revision checks

| Destination | State | Last verified file | Next revision action | Deadline or hold |
| --- | --- | --- | --- | --- |
| Amazon KDP | **Pre-order live — Updates in review**; ASIN `B0HLRC3D2T`, title `A3E2EMJUGIS959`; scheduled 11 November | Final EPUB **2026-10-27 · 060dd4c**, SHA-256 `bb215da9…57568d`, uploaded and submitted with explicit agreement approval | Verify approval; future revisions use the same [Content](https://kdp.amazon.com/en_US/title-setup/kindle/A3E2EMJUGIS959/content) record | Deadline **7 November 2026, 23:59 GMT** (**8 November, 00:59 Brussels**); recheck timer before another update |
| Apple Books | **On hold by author decision**; no US EIN for company account; Draft2Digital route deferred | None | Resume only when author chooses an eligible direct account or distributor | No Apple release or pre-order is scheduled |
| Google Play Books | Submitted; **preliminary account review, up to 30 days**. Title `GGKEY:YJLK7ZUZTC7`; release 11 November, pre-orders enabled; page count 176 | Final EPUB **060dd4c**, same full hash as above; **version 2 Processed content, Success**, nonblocking CSS warning. Final stamp and sampled rendered pages verified | Verify account approval and public listing | November 11 availability is uncertain while review blocks going live. Content/metadata cutoff 3 days before release. Support contact declined |
| Kobo Writing Life | Final update **submitted**, confirmation All changes updated; release/publication 11 November and pre-orders rechecked after reload | Final EPUB **060dd4c**, same full hash as above; content ID `2f08f5f3-5746-41f4-b1f7-9ac116008d6e`; validation ready | Verify store processing and public listing | At least 72 hours before release; operational target 6 November for further changes |
| IngramSpark paperback | **Submitted 28 October; Creating Title Record**; title CSS9772605, 176 pages, Groundwood, matte, 55% discount, no returns, EUR17.99; release/on-sale 11 November 2026 | Frozen 176-page interior **060dd4c**, SHA-256 `76a109f7…ece77`; production cover SHA-256 `e8f3dc83…ac4c25`, Uploaded 28-OCT-26, 18.57 MB. Both validation checks: no errors | Inspect provider eproof when ready, approve and enable distribution | Provider says digital proof in **3–5 days**. No file preparation remains. No paid order placed |
| KBR / Wettelijk Depot | **Partial/uncertain submission**: server reported document `22891981` and PDF `22891983`; no UI receipt. Earlier account record `22890602` is Aangifte | Final reading PDF **060dd4c**, hash `bae533c1…b6b1fbc`, supplied through file chooser; complete attachment receipt not verified | Preserve form and IDs; verify receipt and duplicates before any further Send click | Two printed copies still required. Author declined support contact; do not claim completed deposit |

## After each manuscript change

1. Check the actual manuscript diff and source blob. Preserve unrelated edits.
2. Run `bun run storyline:check` and `bun run book:export`. Resolve export errors and inspect affected passages and ebook navigation.
3. Record the new source blob, export stamp, and EPUB/cover SHA-256 values here.
4. Replace the EPUB at **each of KDP, Apple Books, Google Play Books, and Kobo that has received an earlier file**. Preview each store's processed edition. Uploading a file is separate from submitting or publishing its update.
5. Verify the release date remains 11 November 2026 and check processing/review status. Record the new version separately for every store; do not mark a batch complete from one store's result.
6. Update IngramSpark and KBR separately with their final PDF files. If print page count changes, regenerate the printer template and cover geometry before submission.
7. Recheck public listings after approval. Earlier customers may retain their original download; do not promise automatic replacement of purchased copies.

## Deadline sources

- [Apple web publishing and updates](https://authors.apple.com/support/4574-publish-book-from-web).
- [Apple file replacement](https://itunespartner.apple.com/books/support/29-edit-book-files): use **Update a Previously Submitted Book** in the publishing portal. Updates are possible during review but restart review; uploading the old file again is required to undo a replacement.
- [Apple pre-orders](https://itunespartner.apple.com/books/support/31-set-up-book-pre-order). Apple allows metadata-only pre-orders and says not to upload incomplete or dummy files. The current candidate is a complete working manuscript; do not mislabel it as the final approved edition.
- [Google pre-orders](https://support.google.com/books/partner/answer/2364635?hl=en).
- [Google file replacement](https://support.google.com/books/partner/answer/14173419): upload the new file on the existing title's **Content** tab; verify **Processed content**, not just pending upload history.
- [Kobo pre-order guide](https://kobowritinglife.zendesk.com/hc/en-us/articles/360059386491-KWL-Guide-to-Pre-Orders).
- [KDP pre-orders](https://kdp.amazon.com/en_US/help/topic/G201499380).

## Setup log

27 October: author authorized direct account/title setup and upload of the current version where pre-release replacement is possible, then explicitly asked to check previews and submit Google Play and Kobo pre-orders for 11 November. Both Publish actions succeeded and their saved catalog states were independently checked. Google is pending account review; Kobo is in progress. Neither public pre-order listing has yet been verified. Apple remains explicitly on hold.

### Preview and submission verification

- Browser download methods timed out for Kobo. Direct navigation reported `net::ERR_BLOCKED_BY_CLIENT`; no browser protection was changed. The author manually reopened the failed URL and downloaded `/Users/marcel/Downloads/ebook.epub`.
- That downloaded EPUB's SHA-256 is **6f1ec243773fdc45cf5469db3273e28fa8306606b245ed11ce2a2844447f4e07**, identical to the uploaded `dist-book/sacred-struggle.epub`. Its embedded title page confirms **Version 2026-10-26 · e07ebf2**.
- Imported the exact matching upload into the local Books reader. Inspected the introduction typography, Part 1 artwork and chapter layout, and table-of-contents navigation to Concepts and Terminology. No clipping, missing artwork, or broken chapter navigation was observed in these sampled pages. Cover image was separately inspected. Evidence: `/private/tmp/epub-preview-part-one.png`. This was a local EPUB preview, not successful Google web-reader QA.
- Ran **`epubcheck /Users/marcel/Downloads/ebook.epub`**: exit 0, **0 fatals / 0 errors / 0 warnings / 0 infos**.
- Adding `marcel@samyn.co` as a Google content reviewer was initially rejected by automatic approval review as an access change. The author then explicitly approved that account's full pre-publication access. The reviewer is now visibly saved on Google's Content tab. No other reviewer was added.
- Google's file processing now reports **Success**. The title appears in the approved reviewer's Google library, but opening its web reader reports **Can't open this book / Try again later**. This remains a preview limitation; no claim of verified Google rendering is warranted.
- Clicked Kobo **Publish** once. The title page confirmed **All changes updated. It will take 1–3 days for them to be reflected on the store.** A fresh catalog read showed **1 in progress**. Reopened the title and verified both publication and release dates **11/11/2026**, Allow pre-orders checked, and the file replacement control still available.
- Clicked Google **Publish** once. It confirmed **Congratulations / You've successfully added your book to Google Play and Google Books**. After Done, the catalog showed **Pending account review**. Its saved Summary says **Your book is not live** and suggests contacting support if more than 24 hours have elapsed since submission. This is a review state, not a confirmed live listing.
- Submission evidence: `/private/tmp/google-preorder-submitted.png` and `/private/tmp/kobo-preorder-in-progress.png`.
- Final text fixes remain possible. Use the same title records; do not create duplicate editions or identifiers. Recheck each release date after replacing files, especially on Kobo. Finish final-file updates by **6 November** as an operational target, ahead of all known store cutoffs. This target is not a claim that each platform has the same hard deadline.
- After submission, verified Google's **Upload a file** and Kobo's **Select file** replacement controls remain available. Both saved release dates are still **11 November 2026** and both pre-order options remain enabled.
- Google pricing correction: the initial EUR 0.89 base price excluded tax, so the Belgian catalog price appeared as EUR 0.94. Changed **Is tax included? → Yes** and saved. Independently verified effective list prices **Belgium EUR 0.89**, **France EUR 0.89**, **Netherlands EUR 0.89**, **United States USD 0.99**. Do not revert tax inclusion during later updates.

### Google Play Books

- Entry: https://play.google.com/books/publish/ . Current signup: https://play.google.com/books/publish/u/0/prelogin/signup .
- Existing Google session is `marcel@samyn.co`.
- Entered Publisher type **Publisher**, name **Kalon Solutions BV**, country **Belgium**, website **https://kalon.solutions**. Next advanced to step 2.
- Both optional marketing/research email boxes remain unchecked.
- Author completed the account terms and onboarding. Home and catalog load for publisher account **9546288706524585703**. Preliminary policy review still blocks publishing.
- Created a single ebook draft with free Google identifier **GGKEY:YJLK7ZUZTC7**; no ISBN allocated. Edit URL: https://play.google.com/books/publish/u/0/a/9546288706524585703#book/GGKEY:YJLK7ZUZTC7/info .
- Saved title, subtitle, approved description, English, Kalon Solutions BV, 172 provisional pages, release and publication date **2026-11-11**, and Allow pre-orders **Yes**. Google explicitly displayed finalized-content requirement **at least 3 days before release**.
- Selected BISAC **COM100000** Generative AI, **COM079000** Computers / Social Aspects, and **SEL016000** Self-Help / Personal Growth / Happiness, then saved and continued.
- Author **Marcel Samyn** saved. No series. DRM **No (recommended)** saved; Google Books preview 20%, worldwide preview rights, publisher website https://kalon.solutions. Other preview defaults retained, including copy/paste limit 0% and preview before release enabled. Accessibility attestations remain unspecified; no unsupported certification made.
- Price **EUR 0.89 including tax**, WORLD; review shows **Worldwide (66 countries)**. Currency conversion is enabled at account level. Effective BE/FR/NL prices verified EUR 0.89; US USD 0.99. Review confirms title, author, publisher, all three genres, EPUB and front cover. **Publish submitted successfully; Pending account review**.
- Uploaded `dist-book/sacred-struggle.epub` and `dist-book/cover.jpg`; Google renamed them `GGKEY:YJLK7ZUZTC7.epub` and `GGKEY:YJLK7ZUZTC7_frontcover.jpg`. Cover is in **Cover files**. EPUB is version 1 and now reports **Success**, with nonblocking warning `Check CSS in ePub`.
- Opened the CSS warning details. Google explicitly says these warnings **do not prevent the book from going live**. Eleven warnings normalize font `url("...")` quotes to `url('...')`; three remove unsupported `-webkit-hyphens` declarations (`auto`, `none`, `manual`). The source already includes standard `hyphens` fallbacks for paragraphs and headings. Do not strip embedded fonts, change the visual design, or call the EPUB invalid based on this warning alone. Check the processed typography before public submission; consider quote normalization in a later export only if useful. Evidence: `/private/tmp/google-books-css-warning.png`.
- Reopened About the book after visiting Content/Pricing/Review and independently rechecked both saved dates **2026-11-11** and pre-orders **Yes**. Upload-candidate SHA-256 values still match the local files after all uploads.
- Assigned storefront identifier **tIwiEgAAQBAJ**: https://play.google.com/store/books/details?id=tIwiEgAAQBAJ . Submitted, but public availability is not yet verified while account review is pending. Owner reviewer access is saved; web-reader preview did not open.
- Handoff screenshot: `/private/tmp/google-books-account-approval.png`.

### Apple Books

- Working entry: https://authors.apple.com/epub-upload . Author completed Apple Account sign-in. The uploader briefly showed the seller selector loading but then returned to its entry screen; no usable publisher account was established.
- The older iTunes Connect signup shell left its authentication panel spinning after a reload. Use the working web entry above when resuming.
- [Apple's company-account requirements](https://itunespartner.apple.com/books/support/4850-create-apple-books-account) require a US tax ID for a company. The author confirmed **no US EIN** and chose **Leave Apple on hold for now** when offered Draft2Digital. Do not switch the publisher to an individual, apply for an EIN, create a distributor account, or pay activation fees without a new decision.
- No title record exists and no EPUB or cover has been uploaded.
- Handoff screenshot: `/private/tmp/apple-books-signin.png`.

### Kobo Writing Life

- Entry: https://writinglife.kobo.com/v2/dashboard . Author completed sign-in and registration.
- Kobo registration and email verification completed on 27 October.
- Kobo account onboarding completed; the catalog permits book creation.
- Created ebook draft **031ad3d2-6a7c-4a01-a84f-783466ab0368**. Edit: https://writinglife.kobo.com/v2/ebooks/ebook/031ad3d2-6a7c-4a01-a84f-783466ab0368 .
- Title, subtitle, author, approved description, Kalon Solutions BV, English, release **11 November 2026**, and **Allow pre-orders** checked. After submission, both publication and release dates show **11/11/2026**. Kobo assigned Book ID **1990000074165**, now locked in its eISBN field; this is a store-generated identifier, not another assignment from the author's ISBN prefix. Paperback ISBN is entered only in **Primary print ISBN**.
- Three accurate categories selected: **Nonfiction / Computers / Advanced Computing / Artificial Intelligence**; **Nonfiction / Health & Well Being / Self Help / Self Improvement / General**; **Nonfiction / Religion & Spirituality / Philosophy / General**. Kobo's displayed taxonomy did not offer the same Generative AI / Happiness labels as Google, so no unrelated narrow category was used.
- Public domain **No**; DRM **No**; worldwide rights **Yes**. Kobo Plus and OverDrive library distribution **unchecked**, pending a separate author choice. No exclusivity accepted.
- Lowest paid prices shown by Kobo: EUR 0.99; CAD 0.99; USD 0.99; AUD 0.99; GBP 0.99; NZD 0.99; TWD 20; JPY 80; CHF 0.99; HKD 8; ZAR 9.99; MXN 12.99; PHP 35.99; BRL 2.49; INR 49.99. Displayed royalty **45%**. These are the form's minimums, not the higher recommended conversion prices.
- Cover uploaded; accepted cover image ID **9c2a4291-7029-448c-abf7-b95ee97624b9**. EPUB uploaded; download/preview path `/content/031ad3d2-6a7c-4a01-a84f-783466ab0368/18964f95-df2d-4c54-87a2-35d2058a26cd.epub`.
- Validation says **Your eBook is ready to be published to Kobo's catalogue!**. Saved metadata and files, reloaded, and independently confirmed the title, author, release **11/11/2026**, pre-orders checked, print ISBN, all three categories, accepted cover, download/preview link, and validation. Read-only DOM input values confirm public domain **false**, DRM **false**, worldwide rights **true**. Subsequently clicked **Publish** once; update confirmation and catalog **1 in progress** were verified. Existing title remains editable for final-text replacement.
- Saved-draft screenshot: `/private/tmp/kobo-ebook-draft-saved.png` (viewport). Full-page capture returned no data, so viewport evidence was used.
- Handoff screenshot: `/private/tmp/kobo-books-signin.png`.

## Final edition v1.0.0 — 27 October 2026

Tag `v1.0.0` on commit `ecd140a` (main). Source blob `060dd4cf1a7c78949f7f98e3d2d66ebc031e9443`; stamp **2026-10-27 · 060dd4c**. `bun run book:export` passed with EPUBCheck clean.

- `dist-book/sacred-struggle-interior.pdf`: **176 pages** (was 172), copyright page carries ISBN 978-90-838078-0-5 (paperback) and legal deposit D/2026/16522/01. SHA-256 `76a109f7590af583c358733b721d20a5ff202e16774d2f322435f575cb2ece77`.
- `dist-book/sacred-struggle.pdf` (reading edition, no ISBN): SHA-256 `bae533c10ddc17d865e6760a10baa43937b5f59980aa7d6e89955cb7db6b1fbc`.
- `dist-book/sacred-struggle.epub` (no ISBN, no deposit number): SHA-256 `bb215da95ad2ca9ae0597889ddcde53cedb54c086af405c32ce089d74e57568d`.
- `dist-book/cover.jpg` unchanged: SHA-256 `fe046202e2d56543a1006804184b973a381f3a846c2dc24e84e7a2b42bb2c1a0`.

Remaining work is tracked in [the v1.0.0 checklist](v1.0.0-release-checklist.md). KDP and Kobo updates are submitted; Google version 2 processed successfully, but account approval remains pending. Boekenbank has 176 pages. IngramSpark received the final cover and interior and shows Creating Title Record. KBR needs attachment/record confirmation. Apple is deliberately on hold and has no file to replace.

28 October post-submission verification: dashboard and title details both show **Creating Title Record**. Title details retain 176 pages, Groundwood, matte, 6 × 9 inches, ISBN 9789083807805, approved prices/discount/no returns, and publication/on-sale **11-NOV-26**. Distribution is explicitly **No**. The “Why can’t I enable for distribution?” tooltip gives the concrete blocker: **Title has never been in production status**. This provider processing gate prevents distribution activation now; the submission confirmation says digital proof in 3–5 days. Evidence `evidence-v1.0.0/ingram-creating-title-record.png`. No purchase, proof order, support message, or automation was created.
