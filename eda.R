library(survival)
library(tidyverse)
library(gtsummary)
library(gridExtra)

# Exploratory Data Analysis

data("pbc", package = "survival")

#Data Preparation

pbc_randomized_trial <- pbc %>%
  filter(!is.na(trt)) %>%
  mutate(
    treatment = factor(trt, levels = c(1,2),
                       labels = c("D-penicillamine", "Placebo")),
    death = as.integer(status == 2),
    time_years = time / 365.25,
    sex = factor(sex, ordered = TRUE),
    stage = factor(stage, ordered = TRUE),
    edema_f = factor(edema, levels = c(0, 0.5, 1),
                       labels = c(
                         "No edema", 
                         "edema w/ no diuretics or resolved w/ diuretics", 
                         "unresolved with diuretics")),
    ascites_f = factor(ascites, levels = c(0, 1),
                       labels = c("No", "Yes")),
    hepato_f = factor(hepato, levels = c(0, 1),
                      labels = c("No", "Yes")),
    spiders_f = factor(spiders, levels = c(0, 1),
                       labels = c("No", "Yes"))
    
  )

#Table 1: Baseline Characteristics

table1 <- pbc_trial %>%
  select(treatment, age, sex, bili, albumin, copper, protime,
         stage, edema_f, ascites_f, hepato_f, spiders_f, platelet) %>%
  tbl_summary(
    by = treatment,
    statistic = list(
      all_continuous() ~ "{mean} ({sd})",
      all_categorical() ~ "{n} ({p}%)"
    ),
    label = list( 
      age ~ "Age (years)",
      sex ~ "Sex",
      bili ~ "Serum bilirubin (mg/dl)",
      albumin ~ "Serum albumin (g/dl)",
      copper ~ "Urine copper (ug/day)",
      protime ~ "Prothrombin time (sec)",
      stage ~ "Histologic stage",
      edema_f ~ "Edema status",
      ascites_f ~ "Ascites",
      hepato_f ~ "Hepatomegaly",
      spiders_f ~ "Spider angiomata",
      platelet ~ "Platelet count"
    ),
    missing = "ifany",
    missing_text = "Missing"
  ) %>%
  add_p() %>%
  add_overall() %>%
  modify_header(label = "**Characteristic**") %>%
  modify_spanning_header(c("stat_1", "stat_2") ~ "**Treatment Group**")


