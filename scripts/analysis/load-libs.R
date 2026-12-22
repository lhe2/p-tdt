# 2026-12-20
# tdt analysis library/utils loading


# libraries & utils ---------------------------------------------------------------
# libs
library(tidyverse)

#library(patchwork)
library(survival) # Surv()
library(survminer) # ggsurvplot()

library(here)

# util fns

#here("scripts/wrangle/summary.R")

## saving figs
ResToFig <- function(filename){
  today <- format(Sys.Date(), "%y%m%d")
  fn <- paste0("~/Documents/repos/phd/tdt/figs/", filename, "_", today, ".png")

  ggsave(filename = here::here(fn),
         dpi = "print")
}

