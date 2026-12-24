# tdt summary fns
# 2026-12-20


# summary stats -----------------------------------------------------------

# standard error
se <- function(x){ 
  sd(na.omit(x))/sqrt(length(na.omit(x)))
}

# # standard error of a proportion
# where p = x/n
seprop <- function(p, n){
  sqrt((p*(1-p))/n)
}


# ss pivot ----------------------------------------------------------------

SSToLong <- function(wide_ss){
  wide_ss %>%
    pivot_longer(cols = starts_with(c("avg", "se", "prop", "n.")),
                 names_to = c(".value", "response"),
                 names_pattern = "^(avg|se|prop|n)\\.(.*)")
}
