# Bayesian Survival Analysis of the PBC Clinical Trial

## Project Overview

This project applies **Bayesian survival analysis** to the Mayo Clinic's Primary Biliary Cirrhosis (PBC) randomized clinical trial dataset to evaluate treatment efficacy and identify prognostic factors for patient survival. It combines classical frequentist survival methods (Kaplan-Meier, Cox proportional hazards) with Bayesian modeling using the `rstanarm` package, demonstrating how Bayesian inference provides richer uncertainty quantification for clinical decision-making.

**Why this matters:** In clinical trials, understanding not just *whether* a treatment works but *how confident we are* in that estimate is critical for regulatory and medical decisions. Bayesian methods provide full posterior distributions over treatment effects, enabling probability statements like "there is a 92% probability that the treatment hazard ratio is less than 1."

---

## Dataset

**Source:** Mayo Clinic trial of D-penicillamine for Primary Biliary Cirrhosis (PBC), 1974–1984  
**Available in:** `survival` R package (`pbc` dataset)  
**Sample size:** 418 patients (312 in randomized trial + 106 non-randomized)  
**Design:** Double-blind, placebo-controlled randomized trial  

### Key Variables

| Variable | Description | Type |
|----------|-------------|------|
| `time` | Days between registration and event (death/transplant/censored) | Numeric |
| `status` | 0 = censored, 1 = transplant, 2 = dead | Categorical |
| `trt` | 1 = D-penicillamine, 2 = Placebo | Binary |
| `age` | Age in years | Numeric |
| `sex` | Male / Female | Binary |
| `bili` | Serum bilirubin (mg/dl) | Numeric |
| `albumin` | Serum albumin (g/dl) | Numeric |
| `copper` | Urine copper (ug/day) | Numeric |
| `stage` | Histologic stage of disease (1–4) | Ordinal |
| `edema` | Edema status (0: No Edema and no diuretic therapy for edema, 
0.5: Edema present for which no diuretic therapy was given, 
or edema resolved with diuretic therapy, 1 = Edema despite diuretic therapy) | Ordinal |
| `ascites` | Presence of ascites (0,1) | Binary |
| `protime` | Prothrombin time |
