# The Museum of Almost

An interactive fiction about chance, made in ink for DIG 6647, Creative Project 2: Chance Operations.

**Play online:** https://alizarin07.github.io/museum-of-almost/  
**Portfolio:** https://alizarin07.github.io/works/museum-of-almost.html

![A postcard from the museum](assets/postcard.svg)

## How to run it on Windows 11

1. Right-click `MuseumOfAlmost.zip` and choose **Extract All**. Keep all files together in the extracted folder. (Do not run it from inside the zip.)
2. Double-click `index.html`. It opens in your default browser (Microsoft Edge or Chrome).
3. Click the first button to buy a ticket and follow the choices. One visit takes about 6 to 9 minutes.
4. To see a different collection, click **Visit again** at the end, or refresh the page.

Nothing needs to be installed and the piece runs offline. With an internet connection it loads two web fonts (Fraunces and Caveat); without one it falls back to Georgia and Segoe Print, which are built into Windows.

To read or edit the source story, open the `.ink` file in Inky.

## Files

| File | What it is |
|---|---|
| `index.html` | The page you open |
| `*.ink` | The ink source: the story, the random draws and the collecting rule |
| `story.js` | The compiled story (ink JSON) |
| `main.js` | A small player that shows each line according to its ink tags, and rerolls an exhibit in place |
| `exhibits.js` | Maps each exhibit to its photograph |
| `style.css` | Visual design |
| `ink.js` | The inkjs runtime |
| `assets/` | Visual assets (below) |

## The 10 visual assets (made by Zixi)

Ten exhibit photographs, photographed by Zixi at home (October 2026) and processed by Zixi (cutout or polygon crop, grain or halftone, blue or yellow wash).

| # | File | Exhibit |
|---|---|---|
| 1 | `assets/exhibits/01.webp` | A single glove |
| 2 | `assets/exhibits/03.webp` | A cup and a postcard (the spider) |
| 3 | `assets/exhibits/09.webp` | A stamped postcard that was never sent |
| 4 | `assets/exhibits/10.webp` | A message typed and deleted |
| 5 | `assets/exhibits/12.webp` | A book with two bookmarks |
| 6 | `assets/exhibits/20.webp` | A flattened tennis ball |
| 7 | `assets/exhibits/27.webp` | A sentence folded in half |
| 8 | `assets/exhibits/28.webp` | A jar of slightly awkward air |
| 9 | `assets/exhibits/31.webp` | A jar of rainwater |
| 10 | `assets/exhibits/t2.webp` | A disposable sleep mask |

## Other materials and credits

- Other exhibit photographs in `assets/exhibits/`: freely licensed images from Wikimedia Commons (CC BY, CC BY-SA, CC0 and public domain), processed the same way; author, licence and source for each are listed in `CREDITS.md`.
- Interface art (`facade.svg`, `ticket.svg`, `vitrine.svg`, `label_card.svg`, `stamp.svg`, `coin_heads.svg`, `coin_tails.svg`, `postcard.svg`, `wallpaper.svg`) was drawn with AI assistance; see the AI Disclosure. Lumen (`lumen_vest.png`) is adapted from a CC BY-SA photograph, see `CREDITS.md`.
- ink and inkjs by inkle (MIT License): https://github.com/inkle/ink, https://github.com/y-lohse/inkjs
- Fonts: Fraunces (Undercase Type) and Caveat (Impallari Type), Google Fonts, SIL Open Font License.
- AI use: see the AI Disclosure document attached to the submission.
