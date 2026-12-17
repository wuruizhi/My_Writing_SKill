---
name: academic-paper-writing
description: >-
  Use this skill whenever writing, revising, polishing, reviewing, plotting, or
  typesetting academic papers in LaTeX across any CS, systems, networking, or ML
  venue (IEEE Transactions/INFOCOM, ACM SIGCOMM/SOSP/EuroSys/MobiCom, USENIX
  OSDI/NSDI/ATC, NeurIPS/ICML/ICLR, etc.). Encodes the user's distilled
  standards for anti-AI prose, low-fatigue evaluation writing, smart limitation
  framing, math/code fidelity, publication-grade figures/tables, LaTeX/Overleaf
  compatibility, mandatory visual PDF verification, and venue-specific checks.
---

# Academic Paper Writing & Revision Playbook

Apply these rules proactively on every academic paper task so the user never has to repeat them.

---

## 1. Anti-AI & Natural Academic Prose

- **No AI punctuation or filler**:
  - Never use em-dashes (`---`) in prose; restrict `--` to numeric/citation/switch ranges (e.g., `8.0--20.8`, `L1--L2`, `Kullback--Leibler`).
  - Avoid stacked abstract nominalizations (e.g., prefer `Three-stage online architecture` over `Functional decomposition of ... into three online stages`), coined hyphenated jargon, and undefined metaphors (e.g., never write `corrupting the mask channel` or `deployed checkpoint` in simulation studies).
  - Avoid formulaic transitions (`Facing these challenges... Its central design principle is...`) and unsupported production claims (`operators routinely submit via ChatOps`).
- **Standard formatting**:
  - Use standard LaTeX quotes (`` ``gpu'' ``) instead of `\texttt{...}` for ordinary words or keywords.
  - Never wrap ALL-CAPS tokens in `\textsc{...}` (produces no small-caps effect and can trigger missing `scit` font warnings in italic/table-caption contexts).
- **Clean structural flow**:
  - Abstract: concise and scannable; split dense final result sentences into 2–3 crisp sentences.
  - Introduction: map challenges 1-to-1 to design stages and end with a short paper-organization paragraph (when appropriate for the venue).
  - Related Work: prefer `\subsection{...}` over bold lead-in paragraphs in journal papers; open subsections naturally without mechanical listing; avoid truncated-hyphen titles (`Topology-Aware and Network-Aware`, not `Topology- and Network-Aware`); close each group with a concrete contrast to this work.

---

## 2. Evaluation Writing: Conclusion-First, Low Number Fatigue

- **Lead with the takeaway, then standout numbers, then the causal mechanism**:
  - Never narrate tables or figures row-by-row in prose. Assume the reader inspects individual cells directly in the adjacent table/figure.
  - Eliminate dense parallel lists (`A, B, C vs. D, E, F`) and stacked `(vs. ...)` parentheses. Condense into headline ranges, bounds, or standout extremes while **preserving every number required to substantiate core conclusions**.
  - Follow **protagonist-first, cause-to-effect** order (proposed method before baselines; root cause → system effect → metric outcome). Never claim unverified single-mechanism causality.
- **Avoid statistical-report fatigue (`p`-value clutter)**:
  - For systems/networking venues, state the statistical test **once** in Experimental Setup (e.g., exact two-sided paired Wilcoxon signed-rank test, `$p<0.05$`), and keep results prose and figure captions free of inline 4-decimal `$p=0.xxxx$` strings. Let `mean ± std` across matched traces and clean plots carry the comparison.
- **Omit trivial engineering minutiae** from prose (e.g., raw validation seed IDs or hyperparameter details already summarized in the configuration table).

---

## 3. Smart & Honest Limitation Framing

- **100% honest, 0% self-sabotage**:
  - Never hide, fabricate, or delete real numbers, tables, or negative diagnostics.
  - Never put neon spotlights on weaknesses in high-visibility zones (Abstract, Introduction contributions, forward-teasing sentences, or Conclusion's final sentence).
  - Frame boundaries neutrally from a systems/Pareto perspective (e.g., multi-seed delay spread reflects different learned cost-latency operating points where validation selects the balanced point; fixed-rule objective invariance confirms deterministic rules separate hardware tiers while ranking focuses on contention avoidance).
  - Write Future Work as constructive system directions, not a reviewer weakness checklist.
- **Offline pilot before committing new baselines/ablations**:
  - Distinguish **component ablations** (reusing core stages of the proposed system, e.g., `w/o Placement LLM` → belongs in the ablation subsection) from **external baselines** (main table).
  - Run exploratory ablations offline first; integrate into the manuscript only if they strengthen the narrative, otherwise archive cleanly in an experiment `README_REBUTTAL_MEMO.md` for revision readiness.

---

## 4. Math, Symbols, and Code Fidelity

- **Verify every technical description against source code** before editing (feature meanings, graph edges, reward coefficients, learning-rate ownership, static capacity vs. dynamic occupancy checks).
- **Mathematical closure**:
  - Define every symbol before first use; eliminate symbol overloading (e.g., never reuse $\alpha$ for two different parameters in the same table).
  - Never attach unbound time subscripts $t$ to static sets or static optimization problems.
  - Use `subequations` + `\label`/`\eqref` for multi-line constrained problems — never hardcode `(4a)--(4d)`.

---

## 5. Publication-Grade Figures, Tables, and Float Alignment

- **Make results scannable at a glance**:
  - Prefer visual figures (heatmaps, sensitivity curves, annotated bar charts) over huge dense tables whenever possible.
  - In main tables, highlight the proposed method with a light tint (`#E4EFEC`) and fair bolding of all tied bests; consider a compact italicized bottom summary row (`Δ vs. <matched baseline>`) and explicitly note `(same parser and masks)` or `(same inputs)` in the caption to preempt "why compare against this baseline?" questions.
  - In multi-variant comparison tables (e.g., two variants of our method vs. one baseline), tint **all** proposed-method rows together so readers never misread a bolded variant as an unshaded baseline beating our method. With `\multirow`, apply per-cell `\cellcolor` on data columns only (never `\rowcolor`).
  - On paired bar charts, place bold reduction badges (e.g., `−29%`, `−50%`) centered cleanly *above* each bar pair (`max(tops) + offset`) so they never collide with error bars or bar-top values.
- **Plain-English captions**:
  - Describe visual regions directly (`left` / `right`), explain only non-obvious abbreviations, and drop redundant dictionary repetitions like `chip (Chip)` or `VRAM (VRAM)`.
- **LaTeX / Overleaf portability**:
  - Split multi-panel data figures into standalone vector PDF subfigures + shared legend; use `\linewidth` for single-column figures.
  - With `subfig`, put `\label{...}` **inside** `\subfloat[...]{...\label{...}}` and cite as `Fig.~\ref{...}(a)` — **never use `\subref`** (breaks on newer TeX Live / Overleaf).
  - Keep figure/table numbering strictly monotonic with first text reference.
- **Same-page float alignment**:
  - In two-column templates, `table*`/`figure*` always float to the *next* page. Place their source blocks on the preceding page so every major table/figure lands right above its analysis.
  - Eliminate single-line page-break orphans/widows (e.g., via `{\clubpenalty=10000 ... \par}` or light wording trims).

---

## 6. Mandatory Post-Edit Verification Loop

Before reporting any paper edit complete, always run all 4 checks:

1. **Compile cleanly**: Run `pdflatex` twice (or `pdflatex → bibtex → pdflatex × 2` after bibliography changes).
2. **Audit logs exhaustively**:
   ```bash
   grep -iE "^!|warning|overfull|undefined|Output written" main.log || true
   ```
   Confirm exact target page count and **0 Error, 0 LaTeX Warning, 0 Font Warning, 0 Overfull, 0 Undefined** (plus 0 warnings in `main.blg`).
3. **Audit text hygiene**: Verify no stray `---`, `\texttt`, `\subref`, duplicate acronym definitions, or broken `\ref`/`\eqref`/`\cite`.
4. **Visually inspect rendered pages**: Render modified pages to PNG with Ghostscript (`gs -sDEVICE=png16m -r130 ...`) and inspect them directly to verify zero label overlaps, clipped axes, broken shading, formula overflows, float misalignment, or widows/orphans.

---

## 7. Venue-Specific Checklists

### IEEE Journals (TPDS, TMC, TON, JSAC, etc.)
- Abstract: 100–200 words; alphabetical `IEEEkeywords`.
- `IEEEtran` table captions render in small caps: **never** put `\emph{...}` inside `\begin{table}`/`\begin{table*}` captions (triggers `OT1/ptm/m/scit` font warnings).
- Use `\usepackage[caption=false,font=footnotesize,captionskip=2pt]{subfig}` (do not let `caption` override IEEEtran formatting).
- Pre-submission metadata: verify faculty vs. student email domains (`@mail.` vs. `@mail2.`), degree cities/countries in every `IEEEbiography`, funding `\thanks`, `\IEEEmembership{...}`, IEEE AI-disclosure policy, and remove unused legacy `.tex` files before packaging for ScholarOne.

### ACM & USENIX Systems / Networking Conferences (SIGCOMM, OSDI, NSDI, SOSP, EuroSys, INFOCOM, MobiCom)
- **Double-blind check**: scrub author names, affiliations, funding numbers, GitHub/repo URLs, self-identifying file paths, and PDF metadata (`pdftitle`/`pdfauthor`) before submission.
- Respect strict page limits (main body vs. unlimited references/appendices) without illegal margin/font/spacing hacks (`\textfloatsep` compression or shrunk body fonts).
- Include a crisp **Ethics / Artifact Availability** note when required by the CFP.

### ML Conferences (NeurIPS, ICML, ICLR)
- **Double-blind check** + required paper checklist / Broader Impact / Reproducibility / Limitations sections (keep Limitations honest and constructive, clearly separated from main contributions).
- Check multi-seed error bars (`mean ± std` or 95% CI), hyperparameter tables in Appendix, and exact compute/hardware budget reporting.
