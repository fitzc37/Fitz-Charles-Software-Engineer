# Rate My Lecturers · USIU-Africa

![Illustrated preview of the student feedback app](../assets/img/rml-project-preview.png)

**Live product:** [usiu-lecturer-ratings.netlify.app](https://usiu-lecturer-ratings.netlify.app/) · **Project owner:** Fitz Charles · **Status:** Live and iterating

## The idea

Students often need course and lecturer context from other students. Rate My Lecturers is an independent, no-account feedback app for the USIU-Africa community. It gives students a lecturer directory, semester ratings, optional tags, and short written feedback. It is not officially affiliated with USIU-Africa, and it does not verify that a reviewer attended a lecturer’s class.

## What I built

- A responsive student-facing Next.js app and an installable Progressive Web App.
- A Supabase Postgres schema for lecturers, ratings, semesters, and aggregate visit counts.
- Server routes with request validation, rate limiting, and server-only privileged database access.
- A directory response cache to reduce repeated database reads.
- A separate private admin dashboard for aggregate usage and rating analytics.
- A GitHub and Netlify deployment workflow with setup checks and CI.

## Engineering decisions

The active academic term comes from a single `semesters` table row, so ratings, directory summaries, the public semester label, and admin reporting can agree. Student browsers use random tokens for repeat rating edits and estimated visitor counts; those tokens do not identify verified people. The app requests no student name, email, or ID.

The server keeps its Supabase secret out of the client bundle. The database uses row-level security, while writes run through server routes. The public directory can serve a short cached response; writes remain confirmed by the server before the UI reports success.

## What this project demonstrates

This is the most complete product in my portfolio: I had to connect product decisions, interface design, data modeling, deployment, privacy boundaries, operational analytics, and ongoing iteration. It is useful evidence of how I work across a full application, beyond a static landing page.

## Current limits and next work

The app has no student accounts, course-attendance verification, public moderation queue, or published institution-facing product. Its distinct-visitor counter estimates browser tokens, not people. A multi-thousand-user load test has not been run. The next work is to improve the privacy and moderation workflow, run realistic staged load tests, validate return use with a campus pilot, and only then test whether a privacy-protected institution report has a buyer.

See the [scale and revenue readiness guide](rate-my-lecturers-scale-and-revenue.md) for the detailed roadmap and sources.
