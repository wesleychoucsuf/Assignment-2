hist(iris$Sepal.Width,
     main = "Histogram of Sepal.Width",
     xlab = "Sepal Width (cm)",
)
mean(iris$Sepal.Width)
median(iris$Sepal.Width)

quantile(iris$Sepal.Width, 0.73)

pairs(iris[, 1:4],
      main = "Scatterplot of Iris Numerical Variables",
      pch = 19,
      col = iris$Species)
hist(PlantGrowth$weight,
     breaks = seq(3.3, max(PlantGrowth$weight) + 0.3, by = 0.3),
     main = "Histogram of Plant Growth Weights",
     xlab = "Weight")
boxplot(weight ~ group, data = PlantGrowth,
        main = "Boxplot of Weight by Group",
        xlab = "Group",
        ylab = "Weight",
        col = c("red", "green", "blue"))

min_trt2 <- min(PlantGrowth$weight[PlantGrowth$group == "trt2"])
trt1_vals <- PlantGrowth$weight[PlantGrowth$group == "trt1"]
mean(trt1_vals < min_trt2) * 100

pg_high <- subset(PlantGrowth, weight > 5.5)
counts <- table(pg_high$group)
barplot(counts,
        main = "Group Distribution (Weight > 5.5)",
        xlab = "Group",
        ylab = "Count",
        col = heat.colors(length(counts)))

