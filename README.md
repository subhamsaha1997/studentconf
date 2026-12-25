# LIDS Student Conference website template

This is a small static-site template for the annual Sanjoy K. Mitter LIDS Student Conference. It keeps the familiar maroon, white, and editorial layout, but separates conference content from page layout.

## Fast yearly rollover

1. Update `content/site.json` (year, dates, venue, registration links, contact email).
2. Update the people and announcements files in `content/`.
3. Replace `content/program.csv` with the approved, compact schedule. Add talks and abstracts in `content/talks.json`; its entries use ordinary speaker names and talk titles, not IDs.
4. Add speaker images to `assets/images/` and set each speaker's `image` field.
5. Run `python3 scripts/build.py`.
6. Open `dist/index.html` locally, review every page, then publish the entire `dist/` folder.

No third-party Python packages or JavaScript build tools are required.

## Content files

| File | Committee-owned information |
| --- | --- |
| `site.json` | Conference identity, dates, calls to action, contact information |
| `speakers.json` | Plenary speakers' names, affiliations, biographies, photos |
| `organizers.json` | Committee roster |
| `announcements.json` | Homepage news items |
| `panel.json` | Panel topic, description, moderator, and list of panelist names |
| `program.csv` | Compact schedule: sessions, events, plenaries, and student talks |
| `talks.json` | Student talks and their sessions, plus all abstracts |

### Program CSV conventions

Each row has `day`, `session`, `start`, `end`, `kind`, `speaker`, `title`, and an optional `location` (the column appears once any row has one). Rows are shown in file order. `session` is an optional label above the entry. Use `kind=event` for breaks and meals, `kind=panel` for the panel discussion, `kind=plenary` for plenary talks, and `kind=session` for a block of student talks.

### Adding student talks

Add one entry per talk to `talks.json`, with `session` copied exactly from the `title` of a `kind=session` row:

```json
{"speaker": "Name", "title": "Talk title", "session": "Student Session I: Optimization & Networks", "abstract": "..."}
```

The schedule then lists each session's speakers, linked to their abstracts, and the Student Talks page groups talks by session. Within a session, talks appear in file order. The builder reports an unknown session name.

Plenary entries in `talks.json` have no `session`; they are matched to the schedule by `speaker` and `title`, and the builder reports a missing or duplicated one.

The panel entry links to the Panel Discussion page, which reads its day and time from the schedule. Fill in `panel.json` as details are confirmed. Empty fields are omitted from the page.

The light/dark preference persists site-wide. It is stored in the browser when available and is also carried through internal navigation, so it works when previewing the static files locally.

## Publishing and safeguards

The generated files are deliberately separate from source. Never edit `dist/` directly: it is replaced at every build.

The included GitHub Actions workflow checks that the site builds and that every local page, stylesheet, image, and other referenced file exists. Configure your hosting provider to deploy `dist/` only after that check passes. Keep the finished year's `dist/` as its own archived site; start the next committee from this template's source.
