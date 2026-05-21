# Final submission checklist — IN014

## Report & content

- [x] `report.md` personalized (names, course, date 2026-05-21)
- [x] GitHub URL: https://github.com/miquelraurich/IN014_project
- [x] Section 5 metrics verified against `outputs/metrics/*.json`
- [x] ANOVA text corrected (priority significant; sla_plan not; region p ≈ 0.07)
- [x] Prose tone pass (removed templated / filler phrasing)
- [x] Section 6: four individual reflections (Miquel, Bruno, Pablo, Hugo)
- [x] Title page, TOC, table of figures, table of tables, appendix
- [x] No orphaned `<PLACEHOLDER>` tags (Hugo surname left as `[Last Name]` by design)
- [ ] Hugo last name filled in (friend action)
- [ ] Optional: each teammate edits their reflection paragraph

## Outputs & visuals

- [x] `outputs/charts/` — 8 PNGs + `dashboard.html` present
- [x] `outputs/charts/FIGURE_CAPTIONS.md` created
- [x] `outputs/metrics/*.json` present (02, 03, 04, 05, 06, 07, 08)
- [ ] Friends: open `dashboard.html` in browser once

## Code & repo

- [x] Scripts use relative paths via `_paths.py` / `Path(__file__)`
- [x] No secrets in repo
- [x] `requirements.txt` pinned
- [x] `.gitignore` excludes `data/raw/*.csv`, `__pycache__/`, `.DS_Store`, `*.pkl`
- [x] `run_all.sh` syntax validated (`bash -n`)
- [ ] Full `bash run_all.sh` re-run on a clean machine (friend action, ~1–2 min)

## Handoff docs

- [x] `SUBMISSION.md`
- [x] `FUTURE_WORK.md`
- [x] `CHECKLIST.md`
- [x] `README.md` updated with team names

## PDF (optional)

- [x] `report.pdf` generated via `pandoc report.md -o report.pdf --toc` (Unicode symbols normalized for LaTeX)
- [x] Pandoc note in README

## GitHub push (friends)

- [ ] `git init` / add remote / push (see instructions below)
- [ ] Confirm raw CSVs not staged

## Ready for friends to review and submit

**Status:** Code and report are submission-ready pending Hugo surname and one local pipeline re-run for confidence. PDF included (`report.pdf`).
