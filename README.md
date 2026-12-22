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

## Deploy with GitHub Pages

The `main` branch uses the GitHub Actions workflow in `.github/workflows/pages.yml`.

1. In the repository on GitHub, open **Settings → Pages** and set **Build and deployment → Source** to **GitHub Actions**.
2. Commit and push your changes to `main`.
3. Open the **Actions** tab to watch **Check and deploy portfolio**.
4. When the deployment succeeds, open the URL shown in the deployment summary.

The workflow runs the portfolio checks on pull requests and pushes to `main`. Successful pushes to `main` publish the static site automatically. Pull requests run checks without deploying. If a check fails, fix the reported issue and push again.

The expected project URL is `https://fitzc37.github.io/Fitz-Charles-Software-Engineer/`. The sharing metadata in `index.html` uses this URL. Update the metadata if you later configure a custom domain or rename the repository.

The small `sw.js` file retires the service worker from the original site for returning visitors. New visits do not register a worker.

## Checks

```sh
python tests/check_portfolio.py
```

The checks cover local files, fragment links, duplicate IDs, social image dimensions and the absence of runtime scripts. External destinations and mail delivery require separate verification.
