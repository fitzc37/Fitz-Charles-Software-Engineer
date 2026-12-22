# Fitz Charles — Portfolio

[GitHub profile](https://github.com/fitzc37) · [Previously published portfolio](https://fitzc37.github.io/fitzc37/)

A responsive, static portfolio built with semantic HTML and CSS. The page uses local illustrations, system fonts and native disclosure controls. There is no runtime JavaScript or build step.

## Preview locally

From the project directory, run

```sh
python -m http.server 8000
```

Open `http://localhost:8000/` in a browser.

## Edit content

- `index.html` contains the introduction, featured work, technical focus, background and contact links.
- `assets/css/styles.css` contains the visual system and responsive layout.
- `assets/topology.svg` is the original wireframe illustration. Regenerate it with `python scripts/generate-topology.py`.
- `assets/mark.svg` is the browser icon.
- `assets/social-card.png` is the 1200 × 630 social preview. Regenerate it on Windows with `./scripts/generate-social-card.ps1`.

The current study status and featured projects are based on the public [GitHub profile](https://github.com/fitzc37). Update the status and project descriptions when they change. The project interface illustrations use sample content.

## Publish

Deploy the project directory to a static host such as GitHub Pages or Netlify. Relative asset paths support repository subdirectories.

Before publishing, set `og:url` and the absolute Open Graph and Twitter image URLs in `index.html` to the actual deployment URL. The current metadata uses the domain from the original portfolio. Confirm the domain and contact details.

The small `sw.js` file retires the service worker from the original site for returning visitors. New visits do not register a worker.

## Checks

```sh
python tests/check_portfolio.py
```

The checks cover local files, fragment links, duplicate IDs, social image dimensions and the absence of runtime scripts. External destinations and mail delivery require separate verification.
