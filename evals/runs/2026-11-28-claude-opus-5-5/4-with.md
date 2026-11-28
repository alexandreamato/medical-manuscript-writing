Your co-author is not right. No rule in Cochrane, PRISMA 2020 or GRADE requires at least 5 studies for a meta-analysis. Two studies can be pooled. The Cochrane Handbook (v6.5, chapter 10) bases the decision on whether the participants, interventions, comparisons and outcomes are similar enough for a pooled estimate to mean something clinically. Your 3 RCTs have similar populations and the same outcome definition, so that test is met.

**Where the "≥5" idea probably comes from:**
- **Funnel plots and asymmetry tests (Egger, Peters, Harbord)** need about **10 or more** studies (Handbook §13.3.4.4; Sterne et al., BMJ 2011;343:d4002). With 3 trials you should not run them, and you should say so.
- **Estimating heterogeneity with few studies is unreliable.** With 3 trials, τ² is poorly estimated, I² has a very wide uncertainty, and random-effects results can be unstable. That calls for a careful analysis and cautious wording. It does not mean you can't pool.
- **Subgroup analyses and meta-regression** are not realistic with 3 studies.

So the right answer is to pool, choose the methods for the small number of studies, and say plainly what 3 trials cannot tell you.

**Before you write:** check what your protocol (PROSPERO or another registry) said about synthesis. If it set a minimum number of studies, follow it, or report and justify the change. PRISMA 2020 item 24c asks for amendments to be reported.

**What to put in the Methods**

1. The criteria for deciding to pool, set out in advance: clinical and methodological similarity, not a count of studies.
2. A random-effects model with an estimator that works with few studies (REML or Paule-Mandel rather than DerSimonian-Laird), plus the Hartung-Knapp-Sidik-Jonkman (HKSJ) adjustment for the confidence interval.
3. A sensitivity analysis using a common-effect (fixed-effect) model. The HKSJ interval can be very wide with 3 studies.
4. Heterogeneity reported as I² with its CI, τ², and a prediction interval, with a note on how uncertain these are.
5. Funnel plot and asymmetry tests not done, with the reason. Missing evidence still assessed through trial registries, comparison of protocols with publications, and ROB-ME.
6. GRADE, where you will probably have to rate down for imprecision.

**Draft paragraph** (adapt it to your protocol; bracketed parts are placeholders):

> We planned to pool studies in a meta-analysis when participants, interventions, comparators and outcome definitions were judged sufficiently similar for a pooled estimate to be clinically meaningful; no minimum number of studies was set. Three RCTs met this criterion for [outcome]. Effects were expressed as [risk ratios / mean differences] with 95% confidence intervals (CIs) and pooled using a random-effects model with the restricted maximum likelihood estimator of between-study variance (τ²). Because τ² is imprecisely estimated when few studies are available, CIs were calculated with the Hartung-Knapp-Sidik-Jonkman method, and a common-effect (inverse-variance) model was fitted as a sensitivity analysis. Statistical heterogeneity was described with τ², I² with its 95% CI, and a 95% prediction interval, interpreted cautiously given the small number of studies. Funnel plots and tests for small-study effects were not performed because fewer than 10 studies were available; the risk of bias due to missing evidence was instead assessed by searching trial registries, comparing published reports with protocols, and applying the ROB-ME tool. Certainty of evidence was rated with GRADE. Analyses were performed in [software, version].

**In the Results and Discussion:** put "3 RCTs, n = [total]" next to the pooled estimate every time it appears. If the HKSJ and common-effect results disagree, report both and say which is your main result. Put the limitation in the Limitations paragraph: with only 3 trials, heterogeneity can't be reliably assessed or explained, and publication bias can't be tested statistically.

**Things you can cite to your co-author:**
- Cochrane Handbook v6.5, chapter 10: §10.10 on when to pool, and §10.10.4 on random-effects models and methods for few studies.
- Cochrane Handbook §13.3.4.4 on the 10-study rule of thumb for funnel-plot tests.
- Sterne JAC, et al. BMJ. 2011;343:d4002 (doi:10.1136/bmj.d4002).
- Page MJ, et al. BMJ. 2023;383:e076754 (ROB-ME).

If you send me your protocol's synthesis section or your current Methods draft, I can revise it to match.