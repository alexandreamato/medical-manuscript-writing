**Primary outcome (draft)**

> Ulcer within 12 months occurred in 7 of 50 patients (14.0%) in group A and in 15 of 48 patients (31.3%) in group B. The absolute risk difference was −17.3 percentage points (95% CI, −33.5 to −1.0) and the risk ratio was 0.45 (95% CI, 0.20 to 1.00) [*prespecified test*; P = *value*].

**Before this goes into the manuscript**

1. **I calculated these numbers myself from the counts you gave.** They are not results from your planned analysis. Check them in your statistical software, and make sure the 50 and 48 are the patients analysed for the primary outcome, with no one lost to follow-up. If patients were lost, add a sentence on missing data.
2. **Whether the P value falls under 0.05 depends on which test you planned**, so I left it blank:
   - Pearson chi-square: P = 0.041
   - Chi-square with continuity correction: P = 0.071
   - Fisher exact, two-sided: P ≈ 0.053

   The risk ratio's confidence interval reaches 1.00. That fits a result right at the edge of significance. Use the test named in your protocol or statistical analysis plan, not whichever one gives the smaller P. Until that's settled, the paragraph avoids the word "significant" and leads with the effect sizes.
3. **The confidence intervals use the Wald method.** The Newcombe score method gives −33.0 to −0.6 for the risk difference. Whichever you use, name it in Methods.
4. **I didn't use the `age` column.** If your plan specified an age-adjusted model, report that estimate as the primary result and show the unadjusted one alongside it.
5. **I don't know the study design.** I kept "group A" and "group B" and avoided causal wording. If this is a randomized trial, tell me the real arm names and I'll rewrite it in CONSORT style. If it's observational, the wording stays associative.