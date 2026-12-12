# Melbourne Baseball Club — Player Performance & Qualification

**Coaching analysis | Frozen 14-game dataset | Source compiled December 6, 2026**

## Executive summary

This exercise presents separate batting and pitching reports from Melbourne's first 14 supplied player-game batches (through December 5). To reduce misleading rankings caused by small samples, both reports place their **qualified** group before their **limited** group. These labels reflect analyst-defined thresholds for this exercise, not official VSBL eligibility rules.

- **Batting:** 11 players with at least 20 PA appear in the report: 9 qualified (28+ PA), 2 limited. Joshua Hendricks leads the qualified hitters at **.351 AVG** (13 H in 37 AB; 46 PA).
- **Pitching:** All 10 pitchers appear: 6 qualified (14+ outs), 4 limited. Angus Saggers leads the qualified ERA ranking at **3.12 ERA** (1.38 WHIP, 8.2 IP), while Taylor Perrett has logged substantially more innings (**30.1 IP**, 4.15 ERA, 1.22 WHIP).
- **Roster caution:** The source contains 15 batting records and 10 pitching records, but four player names appear in both. That represents **21 distinct player names across the two tables**, not 25 unique players or a confirmed full roster.

## Batting recommendation

**Highlight Joshua Hendricks** based on the batting report alone. His **.351 AVG** is the best among qualified hitters, and 46 PA gives more exposure than some alternatives (though it is still a limited season sample). He has the second-highest PA count among the top three qualified hitters by AVG.

Batting average on its own does not tell coaches how often a hitter reaches via walks or HBP, nor does it capture power and extra-base impact. A hitter could lead in AVG while providing less overall offensive value than a player with a better OBP or slugging profile. The source's incomplete historical HBP and sacrifice-fly fields also make comprehensive OBP/OPS comparisons uncertain.

## Pitching recommendation

**Lean toward Taylor Perrett for an important, longer start**, based only on the available cumulative evidence. Perrett has **91 outs (30.1 IP)** compared with Angus Saggers' **26 outs (8.2 IP)** — roughly **3.5 times the workload**. Although Perrett's **4.15 ERA** is higher than Saggers' **3.12**, Perrett has allowed fewer hits plus walks per inning (**1.22 WHIP versus 1.38**). His larger sample provides a stronger workload signal, although it does not prove that he will pitch better in the next game.

Two useful supporting measures are K/9 and BB/9. Recomputed from the frozen source, **Perrett: 10.38 K/9 and 1.48 BB/9**; **Angus Saggers: 2.08 K/9 and 2.08 BB/9**. An innings-by-appearance breakdown, recent workload, opponent strength, and pitch counts would be especially useful before assigning a long start. Max Saggers is a separate pitcher, with **6.52 K/9 and 4.66 BB/9** in this snapshot.

## Data quality and interpretation limits

The batting and pitching tables are **not independent lists of different people**. Blake Mitchell, Angus Saggers, Joey White, and Taylor Perrett each appear in both, so adding 15 and 10 exaggerates the number of distinct recorded names. Also, the two reports present batting and pitching statistics separately rather than as a consolidated player profile.

The underlying data are **cumulative player totals**, not per-start or per-plate-appearance event logs. These analyses cannot establish whether a rate is due to sequencing, opponent quality, defensive support, or recent trends. The original source has historical recording caveats; internal sums and formulas may reconcile without establishing the correctness of each underlying scorebook entry.

## Reproducibility and authorship

Run `setup.sql`, then `batting_report.sql` and `pitching_report.sql`; the generated CSVs under `expected_outputs/` are the checked results. `validation_checks.sql` contains additional verification, including roster-overlap and K/9-BB/9 calculations. The **two graded SQL queries were submitted by the learner using references** (Week 10 Day 4: 19/20). They reuse earlier Week 10 learning exercises, some of which involved AI coaching. Dataset assembly, verification tooling, and editing/polishing this memo were AI-assisted. The recommendations above are adapted from the learner's own explanations, with supporting rates independently corrected against the source. This is a learning/portfolio exercise, **not a production coaching report**.
