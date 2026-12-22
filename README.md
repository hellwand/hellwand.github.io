# hellwand.github.io

The organization page of [hellwand](https://github.com/hellwand), published at
<https://hellwand.github.io/>.

- `site/` is the page: plain HTML and CSS, no build step. Open `site/index.html` in a browser to
  preview it.
- `.github/workflows/pages.yml` publishes `site/` with GitHub Pages on every push to `main`, once a
  day and on demand. Before upload it writes the latest release of every listed repository into the
  release list (`scripts/stamp-releases.sh`); the committed text there is only what a local preview
  shows.

The project pages are not part of this repository. Each project deploys its own page from its own
`site/` folder:

| Page | Repository |
| --- | --- |
| <https://hellwand.github.io/tasmofleet/> | [hellwand/tasmofleet](https://github.com/hellwand/tasmofleet) |
| <https://hellwand.github.io/nova/> | [hellwand/nova](https://github.com/hellwand/nova) |
| <https://hellwand.github.io/obsbot4linux/> | [hellwand/obsbot4linux](https://github.com/hellwand/obsbot4linux) |
| <https://hellwand.github.io/8bitdo4linux/> | [hellwand/8bitdo4linux](https://github.com/hellwand/8bitdo4linux) |

All five pages share one layout: the same base stylesheet in each repository, with the project's
own accent colour, so every page deploys on its own. The logo is in `site/assets/hellwand.svg`
(`favicon.svg` is the small version for 16 to 24 px).

Font: Geist, [SIL OFL 1.1](site/assets/geist-OFL.txt).
