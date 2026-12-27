# Scale and revenue readiness

This is a practical plan for growing Rate My Lecturers without mistaking traffic for a durable business. It describes the current implementation and the work to do as usage grows. It does not claim that the app is viral, validated, or ready for a large traffic spike.

## What exists today

The product is a student-facing lecturer directory for USIU-Africa. Its Next.js app runs on Netlify and uses Supabase Postgres for lecturer records, semester ratings, anonymous visit events, and summaries. The separate private admin app reads aggregate data. Students do not need an account; their browser creates a random token so the app can count visits and let the same browser update a lecturer’s rating for a term.

The code already has useful foundations: server-side Supabase access, database row-level security, request validation, a database-backed rate limiter, a short Netlify response cache, a PWA install path, and aggregate admin reporting. These reduce exposure and repeat reads, but they are not evidence of capacity under a large concurrent spike.

### Know what the counters mean

The admin and public counter use distinct random browser tokens as an estimate of unique browsers. They do not count verified people or students. One person can appear more than once using multiple browsers/devices or after clearing storage; shared browsers can represent multiple people. A visit event is not the same as an engaged user. Label the number as an estimate and pair it with ratings and repeat activity before using it in a pitch.

## Readiness gaps to close

### 1. Privacy, trust, and moderation

The app asks for no name, email, or student ID, but it stores a random browser token and its hosting/database providers may process request metadata. Describe this as “no account required” and “no direct identity details requested,” not as a guarantee that no identifying data exists. Publish a plain-language privacy notice that explains the token, notes, purpose, retention, providers, contact route, and how someone can request correction or deletion. Set a retention policy before collecting materially more data.

Notes are public feedback and can contain personal or harmful material. Before inviting a large audience, add a visible reporting path, a review queue, clear rules, an appeal/contact route, and a documented response target. Add database and admin audit trails for moderation actions. Decide how lecturers can request review or correction without allowing coordinated takedowns of fair criticism. Keep the student experience free of pressure to identify themselves.

For a Kenyan education-related service, get advice on the controller/processor roles, lawful basis, notices, registration, vendor contracts, and data-subject request handling before institutional rollout or monetization. The ODPC says registration requirements cover data controllers/processors and lists provision of education among categories that are not exempt from mandatory registration; confirm how the rules apply to this specific service with the ODPC or qualified Kenyan counsel. [ODPC registration FAQ](https://www.odpc.go.ke/faqs/) · [ODPC education-sector guidance](https://www.odpc.go.ke/wp-content/uploads/2024/02/ODPC-Guidance-Note-for-the-Education-Sector.pdf)

### 2. Traffic, availability, and cost

Do not buy capacity or rewrite the rate limiter based on a viral hypothetical. First capture a baseline, load-test a staging copy, and watch the actual bottleneck. Each uncached directory refresh queries Supabase; each limited write path also uses a database RPC. Under sustained traffic the database, function concurrency, connection count, or rate-limit table may become the constraint. Review indexes and query plans, and use Supabase pooling where the connection pattern calls for it. Keep a staging project for load tests so test traffic cannot pollute live ratings.

Before a campaign or press launch:

1. Run realistic staged tests for browse, search, rating submit, and lecturer add flows. Increase traffic gradually and test bursts plus sustained use.
2. Record a baseline and thresholds for API p95 latency, error rate, successful rating writes, database CPU/connections, and function concurrency. Set alerts and identify who responds.
3. Review Netlify function logs and usage and Supabase database performance, storage, and plan limits. Make a rollback/maintenance plan and test a backup restore.
4. Export backups to a separate location and verify recovery. Supabase backup features vary by plan; do not assume a free project gives you the recovery guarantees a business needs. [Supabase production checklist](https://supabase.com/docs/guides/deployment/going-into-prod) · [Supabase backups](https://supabase.com/docs/guides/platform/backups) · [Supabase connection pooling](https://supabase.com/docs/guides/database/connecting-to-postgres/pooling-and-limits) · [Netlify function logs](https://docs.netlify.com/build/functions/logs/) · [Netlify observability](https://docs.netlify.com/manage/monitoring/observability/overview/)

Track hosting, database, backup, email, analytics, and support costs against monthly active use. Set spend alerts. A spike can increase function and database usage even if the app has no revenue yet. Confirm plan quotas and burst behavior in the actual accounts before a promotion; pricing and quotas change.

### 3. Product metrics that answer useful questions

Build a small weekly dashboard with definitions beside every number:

| Metric | What it helps answer | Caveat |
| --- | --- | --- |
| Successful rating writes | Is the core action working? | Exclude rejected/failed requests. |
| Ratings per estimated unique browser | Are visitors contributing? | Browser-token estimate, not people. |
| Returning browser-token rate at 7 and 30 days | Does the service bring people back? | Token resets and shared devices distort it. |
| Search-to-rating conversion | Does finding a lecturer lead to useful action? | Instrument events without logging note text. |
| Directory coverage | Are searched-for lecturers present? | Track missing-lecturer requests and resolution time. |
| Report volume and time to review | Is abuse or harmful content increasing? | A low report count can also mean reporting is hard to find. |
| Availability, p95 latency, and write error rate | Is the app reliable as load grows? | Segment by route and hosting/database layer. |

Add event analytics only with a disclosed purpose and data minimization. Never send note contents, visitor tokens, or raw IP addresses to general-purpose product analytics. Keep internal reliability logs separate from product usage metrics and limit access.

## Staged plan

### Now: make the first campus experience dependable

- Keep the database’s `is_active` semester row as the only term source for student app, writes, and admin. Set up the next term in Supabase; don’t change a front-end constant.
- Add privacy, community standards, and report-content links to the public app. Make moderation operational before promotion.
- Do a real end-to-end hosted rating write and correction/edit check, then run a small invited pilot. Confirm a backup restore and alerts.
- Ask students what helps them choose courses and what makes ratings credible. Measure return use and missing-directory coverage, not just page views.

### First campus growth

- Recruit a small, diverse student pilot across schools and terms. Explain how to contribute constructively and how reports are handled.
- Review feedback weekly. Fix search gaps, mobile friction, slow requests, and moderation delays before expanding invitations.
- Publish transparent methodology: how averages work, when a rating can be edited, and that enrollment/course attendance is not verified.
- Start staged load tests from observed peak traffic; scale only when metrics show a bottleneck.

### If traffic suddenly spikes

- Watch error rate, p95 latency, successful writes, Netlify function concurrency/usage, and Supabase resource metrics together.
- If reads slow first, inspect the directory query and cache hit rate. If writes slow first, inspect the rate-limit RPC, indexes, and database capacity. Change one constraint at a time and retest.
- Enable a clear status notice if write reliability degrades. Preserve submitted feedback and avoid suggesting a rating succeeded until the server confirms it.
- Keep a tested rollback and recovery path. Contact hosting/database support early if observed usage is beyond the current plan’s limits.

## Revenue hypothesis

Keep the student product free while the trust and usefulness loop is being proven. A plausible later business is an institution-facing subscription for aggregate, privacy-protected trends, course planning signals, and longitudinal reporting. Interview departments and student-affairs teams first; get a paid pilot or clear budget evidence before building a large analytics product. Price around a buyer’s recurring decision value and support cost, not around raw student records. [Stripe SaaS pricing and packaging overview](https://stripe.com/en-gi/resources/more/saas-pricing-and-packaging-strategy)

The institution paying for a report must not get to rewrite ratings or identify reviewers. Use minimum cohort thresholds (for example, suppress any breakdown with fewer than five contributors), combine categories where needed, and avoid individual-level exports. Never sell raw notes, visitor tokens, or student identities. Seek privacy/legal review before any commercial reporting, especially if small cohorts or course/time filters could reveal who contributed.

Other routes to validate are campus partnerships, sponsored student resources with clear labeling, or an independently funded student service. Avoid ads targeted from sensitive feedback. A revenue model is not validated until a real buyer commits and students continue to trust the platform.

## GitHub and investor credibility

Keep the public README honest about what works, what has not been tested, who the app serves, and the architecture. Keep secrets and private admin configuration out of the public repository. Add a product contact route and a security reporting route before inviting broad public contributions. Choose a license deliberately: package metadata currently says ISC, but this repository has no license file, so reuse and commercial rights are not clearly granted by the repo itself. Resolve that with the owner before pitching it as open source or accepting outside contributions.

## References

- [Supabase production checklist](https://supabase.com/docs/guides/deployment/going-into-prod)
- [Supabase production security checklist](https://supabase.com/docs/guides/security/production-checklist)
- [Supabase Row Level Security](https://supabase.com/docs/guides/database/postgres/row-level-security)
- [Supabase backups](https://supabase.com/docs/guides/platform/backups)
- [Supabase connection pooling and limits](https://supabase.com/docs/guides/database/connecting-to-postgres/pooling-and-limits)
- [Netlify function logs](https://docs.netlify.com/build/functions/logs/)
- [Netlify observability](https://docs.netlify.com/manage/monitoring/observability/overview/)
- [ODPC education-sector guidance](https://www.odpc.go.ke/wp-content/uploads/2024/02/ODPC-Guidance-Note-for-the-Education-Sector.pdf)
