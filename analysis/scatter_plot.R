table <- read.csv("data/CLEAN_TABLES.csv", stringsAsFactors = FALSE)

nrow(table)
head(table)
sum(is.na(table$smoking_pct))
sum(is.na(table$heavy_drinking_pct))

test <- cor.test(table$heavy_drinking_pct, table$smoking_pct)
test
r <- round(test$estimate, 2)

for (g in unique(table$age_group)) {
  sub <- table[table$age_group == g, ]
  print(paste(g, "r =", round(cor(sub$heavy_drinking_pct, sub$smoking_pct), 2)))
}

png("figures/figure2_scatter_association.png", width = 900, height = 550)
plot(
  table$heavy_drinking_pct,
  table$smoking_pct,
  xlab = "Heavy Drinking Prevalence (%)",
  ylab = "Smoking Prevalence (%)",
  main = paste("Figure 2. Group-Level Association (r =", r, ")")
)
abline(lm(smoking_pct ~ heavy_drinking_pct, data = table), col = "red")
dev.off()

ages <- unique(table$age_group)
cols <- c("blue", "darkgreen", "orange")
png("figures/figure2b_by_age_group.png", width = 900, height = 550)
plot(
  table$heavy_drinking_pct,
  table$smoking_pct,
  col = cols[match(table$age_group, ages)],
  xlab = "Heavy Drinking Prevalence (%)",
  ylab = "Smoking Prevalence (%)",
  main = "Figure 2B. Group-Level Association by Age Group"
)
legend("topleft", legend = ages, col = cols, pch = 1)
dev.off()
