# Is there a minimum number of studies for a meta-analysis?

**No, your co-author is not right.** No major methods authority sets a 5-study minimum. The Cochrane Handbook, PRISMA 2020 and GRADE don't, and none of them ban pooling 2–4 studies. The Cochrane Handbook (Ch. 10) says a meta-analysis needs at least two studies, and the real question is whether pooling makes sense. Three RCTs with similar populations, the same comparison and the same outcome definition are a reasonable case for pooling.

The "rule" is probably a mix-up with these real limits on small numbers of studies:

| Analysis | Usual guidance |
|---|---|
| Funnel plot / Egger's test for small-study effects | Needs **≥10 studies** (Cochrane Handbook Ch. 13) |
| Subgroup analysis / meta-regression | About **10 studies per covariate** |
| Estimating between-study variance (τ²) | Unreliable with few studies |
| Random-effects inference | DerSimonian–Laird CIs are too narrow with few studies |

So you can pool. What you should avoid with 3 studies is publication-bias tests and subgroup or moderator analyses, and you should interpret the heterogeneity statistics cautiously.

## Analytical choices with k = 3

1. **Decide on clinical and methodological grounds first.** If the populations, interventions, comparators and outcomes are truly similar, pooling is justified. Statistical heterogeneity statistics should not be what decides it.
2. **Model:**
   - Random-effects is usually still the default. Use REML or Paule–Mandel for τ², not DerSimonian–Laird.
   - Consider the **Hartung–Knapp–Sidik–Jonkman (HKSJ)** adjustment. With very few studies it can give very wide intervals, and occasionally narrower ones than standard methods. Common practice is to report it and use the more conservative interval.
   - Fixed-effect (common-effect) can be justified if you believe there is a single true effect. Report it as a sensitivity analysis either way.
   - A **Bayesian random-effects model** with an informative prior on τ (e.g., Turner et al. 2015 empirical priors) is a good option when there are very few studies.
3. **Heterogeneity:** report τ², I² with its confidence interval, and the prediction interval. Say explicitly that these are imprecise with 3 studies. Note that a prediction interval with k = 3 uses a t-distribution with 1 degree of freedom, so it will be very wide.
4. **Certainty of evidence:** use GRADE. Few studies usually means downgrading for imprecision (check the optimal information size) and possibly for inconsistency. Publication bias can't be tested formally, so assess it qualitatively.
5. **Check your protocol.** If you registered one (e.g., in PROSPERO), follow what it says. If it set a minimum number of studies, keep to it or report the deviation openly.

## Suggested Methods wording

> **Data synthesis.** We pooled studies in a meta-analysis when they were judged sufficiently similar in participants, interventions, comparators and outcome definitions to give a clinically meaningful summary estimate, regardless of the number of studies (Cochrane Handbook, Chapter 10). We used a random-effects model with the restricted maximum likelihood (REML) estimator of between-study variance. Because between-study variance is estimated imprecisely when few studies are available, we also applied the Hartung–Knapp–Sidik–Jonkman adjustment to the confidence interval [and fitted a Bayesian random-effects model with an empirically based prior for between-study heterogeneity (Turner et al., 2015)]. A common-effect (fixed-effect) model was fitted as a sensitivity analysis. We quantified heterogeneity using τ², I² (with 95% CI) and the 95% prediction interval, and we interpret these with caution given the small number of studies.
>
> **Reporting bias.** Because fewer than 10 studies were included, we did not use funnel plots or statistical tests for small-study effects, as these have low power in this situation (Cochrane Handbook, Chapter 13). We assessed the risk of reporting bias qualitatively, including searches of trial registries for unpublished or incompletely reported trials.
>
> **Subgroup and sensitivity analyses.** With only three studies, we did not do subgroup analyses or meta-regression. [Pre-specified sensitivity analyses, e.g., excluding high risk-of-bias studies, are reported descriptively.]
>
> **Certainty of evidence.** We assessed certainty using GRADE, paying particular attention to imprecision and inconsistency given the small number of studies.

In the Discussion, list the small number of studies as a limitation. Say that the pooled estimate and heterogeneity statistics are imprecise and that new trials could change the conclusion.

## References for your co-author

- Cochrane Handbook v6.x, Ch. 10 (meta-analysis) and Ch. 13 (reporting biases, ≥10-study guidance)
- IntHout J, et al. *BMC Med Res Methodol* 2014 (HKSJ vs DerSimonian–Laird)
- Röver C, et al. *Res Synth Methods* 2021 (Hartung–Knapp with few studies)
- Turner RM, et al. *Stat Med* 2015 (heterogeneity priors)
- Valentine JC, et al. *J Educ Behav Stat* 2010, "How many studies do you need?" (argues two studies can be enough)

If you tell me which software you're using (R `meta`/`metafor`, RevMan, Stata), I can give you the exact code for the REML + HKSJ setup and the sensitivity analyses.