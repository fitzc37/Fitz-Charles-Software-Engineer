# Fitz Charles — Portfolio

[GitHub profile](https://github.com/fitzc37) · [Live portfolio](https://fitz-charles-portfolio.netlify.app/)

A responsive portfolio built with semantic HTML, CSS and a small local script for the scroll-aware navigation. The page uses local images and system fonts, with no build step or third-party runtime dependencies.

## Featured work

The portfolio now leads with Rate My Lecturers, a live, semester-aware student feedback product built for the USIU-Africa community. It demonstrates end-to-end product work across the student experience, a Supabase-backed data model, a deployable Next.js app, PWA installation, and a separate private analytics dashboard.

[**Open the live app**](https://usiu-lecturer-ratings.netlify.app/) · [**See the project preview**](assets/img/rml-project-preview.webp) · [**Read the project brief**](https://github.com/fitzc37/Rate-My-Lecturer-USIU/blob/main/docs/scale-and-revenue-readiness.md)

The portfolio also presents **Hawky Link Estate**, a mobile-first website concept for a planned family estate in Homa Bay. The case study covers its home galleries, Phase 1 plan, responsive layout, and image-loading work. The project repository remains private.

[**View the case study**](https://fitz-charles-portfolio.netlify.app/hawky-link.html) · [**Open the repository**](https://github.com/fitzc37/Hawky-Link)

## Preview locally

From the project directory, run

```sh
python -m http.server 8000
```

Open `http://localhost:8000/` in a browser.

## Edit content

- `index.html` contains the introduction, featured work, technical focus, background and contact links.
- `hawky-link.html` is the responsive case study for the Hawky Link Estate website concept.
- `assets/css/styles.css` contains the visual system and responsive layout.
- `assets/js/navigation.js` handles the responsive menu, scroll-aware header, active section link and project reveal animations.
- `assets/img/` contains optimized WebP images; the portrait loads eagerly and project previews load as they approach the viewport.
- `assets/topology.svg` is the original wireframe illustration. Regenerate it with `python scripts/generate-topology.py`.
- `assets/brand/fc-logo.svg` is the FC brand logo source. The favicon and Apple touch icon are in `assets/`.
- `assets/social-card.png` is the 1200 × 630 social preview. Regenerate it on Windows with `./scripts/generate-social-card.ps1`.

The current study status and featured projects are based on the public [GitHub profile](https://github.com/fitzc37). Update the status and project descriptions when they change. The project interface illustrations use sample content.

## Deploy with Netlify

Netlify is connected to the `main` branch. The `netlify.toml` file checks the site and prepares the `dist` directory. Netlify publishes the site after each successful push to `main`. Pull request deploy previews are available through the connected GitHub project.

## Deploy with GitHub Pages

The `main` branch uses the GitHub Actions workflow in `.github/workflows/pages.yml`.

1. In the repository on GitHub, open **Settings → Pages** and set **Build and deployment → Source** to **GitHub Actions**.
2. Commit and push your changes to `main`.
3. Open the **Actions** tab to watch **Check and deploy portfolio**.
4. When the deployment succeeds, open the URL shown in the deployment summary.

The workflow runs the portfolio checks on pull requests and pushes to `main`. Successful pushes to `main` publish the static site automatically. Pull requests run checks without deploying. If a check fails, fix the reported issue and push again.

The live portfolio is `https://fitz-charles-portfolio.netlify.app/`. The sharing metadata in `index.html` points to Netlify. GitHub Pages also publishes at `https://fitzc37.github.io/Fitz-Charles-Software-Engineer/`. Update the canonical and sharing metadata if you change your primary domain.

The small `sw.js` file retires the service worker from the original site for returning visitors. New visits do not register a worker.

## Checks

```sh
python tests/check_portfolio.py
```

The checks cover local files, fragment links, duplicate IDs, social image dimensions and the permitted local navigation script. External destinations and mail delivery require separate verification.
