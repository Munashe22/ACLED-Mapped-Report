# Living Near Conflict: Mapping Civilian Exposure in Myanmar

Final report for DSAN 6000 (Georgetown University), written as a
[Quarto Manuscript](https://quarto.org/docs/manuscripts/).

- **Web version:** https://munashe22.github.io/ACLED-Mapped-Report/
- **PDF:** linked under *Other Formats* in the page header
- **Pipeline code:** https://github.com/Munashe22/ACLED-Mapped

## Files

- `index.qmd`: the article
- `references.bib`: bibliography
- `images/`: figures
- `_quarto.yml`: manuscript config (HTML + PDF)
- `breakable-code.lua`: lets long inline code wrap in the PDF

## Build and publish

Requires [Quarto](https://quarto.org) and a TeX distribution (`quarto install tinytex`).

```bash
quarto preview          # live preview while editing
quarto render           # build HTML + PDF into _manuscript/
quarto publish gh-pages # render and push to the gh-pages branch
```
