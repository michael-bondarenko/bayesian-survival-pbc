library(survival)
library(tidyverse)

data("pbc", package = "survival")

pbc_trial <- pbc %>%
  filter(!is.na(trt)) %>%
  mutate(
    treatment <- factor(trt, levels = c(1,2),
                       labels = c("D-penicillamine", "Placebo")),
    death = as.integer(status == 2),
    time_years = time / 365.25,
    sex = factor(stage, ordered = TRUE),
    stage = factor(stage, ordered = TRUE),
    edema_cat = factor(edema, levels = C(0, 0.5, 1),
                       labels = c(
                         "None", "Untreated or resolved", "Despite DIuretics")),
    ascites_f = factor(ascites, levels = c(0, 1),
                       labels = c("No", "Yes")),
    hepato_f = factor(hepato, levels = c(0, 1),
                      labels = c("No", "Yes")),
    spiders_f = factor(spiders, levels = c(0, 1),
                       labels = c("No", "Yes"))
    
  )
